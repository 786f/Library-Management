import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:library_management_system/Provider/book_provider.dart';
import 'package:library_management_system/Screens/add_to_cart_screen.dart';
import 'package:library_management_system/Utils/colors.dart';
import 'package:provider/provider.dart';

import '../Api/Api.dart';
import '../Loader.dart';
import '../Provider/cartProvider.dart';
import '../Screens/bookadd.dart';
import '../Screens/gotocartscreen.dart';
import '../sidebar.dart';
import 'VendorPopup.dart';
import 'booklistpopup.dart';

class BookListPage extends StatefulWidget {
  @override
  State<BookListPage> createState() => _BookListPageState();
}

class _BookListPageState extends State<BookListPage> {
  // late BookListingProvider BookPro ;
  @override
  // void initState() {
  //   BookPro=BookListingProvider();
  //   super.initState();
  // }
  Map<String, dynamic> gotocart = {};
  final TextEditingController searchController = TextEditingController();
  final TextEditingController qtyController = TextEditingController();

  final TextEditingController priceController = TextEditingController();

  final ValueNotifier<double> totalNotifier = ValueNotifier(0.0);

  List<dynamic> bookListing = [];
  List<dynamic> filteredBooks = [];
  List<dynamic> filteredCategories = [];

  void calculateTotal() {
    final qty = double.tryParse(qtyController.text) ?? 0;
    final price = double.tryParse(priceController.text) ?? 0;

    totalNotifier.value = qty * price;
  }

  void fetchBooks() async {
    var response = await Api.BookListing();
    if (response != null) {
      setState(() {
        bookListing = response;
        filteredBooks = response;
      });
    }
  }

  void _filterBooks(String query) {
    query = query.toLowerCase();
    setState(() {
      filteredBooks = bookListing.where((book) {
        final title = book['title'].toString().toLowerCase();
        return title.contains(query);
      }).toList();
    });
  }

  @override
  void initState() {
    super.initState();

    fetchBooks();
    searchController.addListener(() {
      _filterBooks(searchController.text);
    });
  }

  @override
  Widget build(BuildContext context) {
    final appColor = AppColor();
    final bookListProvider = Provider.of<BookProvider>(context);

    return Scaffold(
      backgroundColor: appColor.backColor,
      appBar: AppBar(
        backgroundColor: Header.backgroundColor,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              'Books',
              style: TextStyle(
                color: appColor.buttonColor,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: 16),
            Padding(
              padding: const EdgeInsets.only(left: 80),
              child: SizedBox(
                height: 30,
                width: 100,
                child: TextField(
                  controller: searchController,
                  decoration: InputDecoration(
                    hintText: 'Search',
                    filled: true,
                    fillColor: appColor.backgroundColor,
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                      borderSide: BorderSide.none,
                    ),
                    suffixIcon: const Icon(Icons.search),
                  ),
                  onChanged: (value) {
                    _filterBooks(value);
                  },
                  cursorColor: const Color(0xFF5b6bf5),
                ),
              ),
            ),
          ],
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: FutureBuilder(
              future: Api.BookListing(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Loader(color: Colors.red, size: 55);
                } else if (snapshot.hasData) {
                  var hasData = snapshot.data;
                  List<dynamic> bookListing = hasData ?? [];

                  if (bookListing.isNotEmpty) {
                    return ListView.builder(
                      padding: const EdgeInsets.only(bottom: 100),
                      itemCount: filteredBooks.length,
                      itemBuilder: (context, index) {
                        final book = filteredBooks[index];

                        return Card(
                          color: appColor.buttonColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          elevation: 2,
                          margin: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 5),
                          child: Row(
                            children: [
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Column(
                                            children: [
                                              const Text(
                                                "Category: ",
                                                style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 14),
                                              ),
                                              Text(
                                                book['category'] ?? '',
                                                style: const TextStyle(
                                                    fontSize: 14),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(width: 16),
                                          Column(
                                            children: [
                                              const Text(
                                                "Sub: ",
                                                style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 14),
                                              ),
                                              Text(
                                                book['sub_category'] ?? '',
                                                style: const TextStyle(
                                                    fontSize: 14),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(width: 16),
                                          Column(
                                            children: [
                                              const Text(
                                                "Sub-Sub: ",
                                                style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 14),
                                              ),
                                              Text(
                                                book['subject'] ?? '',
                                                style: const TextStyle(
                                                    fontSize: 14),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              TextButton(
                                onPressed: () {
                                  showVendorPopup(context, book["id"]);
                                  // showSellPopup(context, book["id"], book["vendor_id"]);
                                },
                                child: const Padding(
                                  padding: EdgeInsets.all(10),
                                  child:
                                      Icon(Icons.add_circle_rounded, size: 25),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  } else {
                    return const Center(child: Text("No books found"));
                  }
                } else {
                  return const Center(child: Text("No books found"));
                }
              },
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(16)),
                    border: Border.all(color: Colors.white.withOpacity(0.3)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton.icon(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => BookAdd()),
                          );
                        },
                        icon: Icon(Icons.add, color: Colors.white),
                        label: Text(
                          'Add Book',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: appColor.client_btn_color,
                          padding: EdgeInsets.symmetric(
                              horizontal: 28, vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                      ElevatedButton.icon(
                        onPressed: () {
    final cartProvider = Provider.of<CartProvider>(context, listen: false);
    final confirmedBooks = cartProvider.getConfirmedBooksMap();

    print('gotocart: $confirmedBooks');

    Navigator.push(
    context,
    MaterialPageRoute(
    builder: (context) => GoToCartScreen(
   confirmedBooks: confirmedBooks,
              id: (cartProvider.getConfirmedBooksMap()['bookId'] ?? '').toString(),
              bookId: (cartProvider.getConfirmedBooksMap()['bookId'] ?? '').toString(),
              qty: (cartProvider.getConfirmedBooksMap()['qty'] ?? '').toString(),
              price: (cartProvider.getConfirmedBooksMap()['price'] ?? '').toString(),
    ),
    ),
    );
    },

    // onPressed: () {
                        //   final cartProvider = Provider.of<CartProvider>(context, listen: false);
                        //   print('gotocart: ${cartProvider.getConfirmedBooksMap()}');
                        //
                        //   confirmedBooks: cartProvider.getConfirmedBooksMap();
                        //   Navigator.push(
                        //     context,
                        //     MaterialPageRoute(
                        //       builder: (context) => GoToCartScreen(
                        //         id: (cartProvider.getConfirmedBooksMap()['bookId'] ?? '').toString(),
                        //         bookId: (cartProvider.getConfirmedBooksMap()['bookId'] ?? '').toString(),
                        //         qty: (cartProvider.getConfirmedBooksMap()['qty'] ?? '').toString(),
                        //         price: (cartProvider.getConfirmedBooksMap()['price'] ?? '').toString(),  confirmedBooks: {},
                        //       ),
                        //     ),
                        //   );
                        // },
                        icon: Icon(Icons.shopping_cart, color: Colors.white),
                        label: Text(
                          'Go to Cart',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: appColor.cartBtn,
                          padding: EdgeInsets.symmetric(
                              horizontal: 28, vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  void showSellPopup(BuildContext context, bookId, id) => showDialog(
        context: context,
        builder: (context) => BookListPopup(
          id: id,
          bookId: bookId,
          qtyController: TextEditingController(),
          priceController: TextEditingController(),
          totalNotifier: ValueNotifier<double>(0.0),
          category: bookListing,
          subject: bookListing,
          onConfirm: () {},
          vendorController: TextEditingController(),
          editionController: TextEditingController(),
          gotocart: gotocart,
        ),
      );
  void showVendorPopup(BuildContext context, bookId) => showDialog(
        context: context,
        builder: (context) => BookListPopup(
          bookId: bookId,
          vendorController: TextEditingController(),
          editionController: TextEditingController(),
          qtyController: TextEditingController(),
          priceController: TextEditingController(),
          totalNotifier: ValueNotifier<double>(0.0),
          onConfirm: () {},
          id: null,
          category: bookListing,
          subject: bookListing,
          gotocart: gotocart,
        ),
      );
}
