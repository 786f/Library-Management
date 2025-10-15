import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:library_management_system/Loader.dart';
import 'package:library_management_system/Modals/Bookmodal.dart';
import 'package:library_management_system/Provider/book_provider.dart';
import 'package:library_management_system/Screens/add_to_cart_screen.dart';
import 'package:library_management_system/Utils/colors.dart';
import 'package:provider/provider.dart';

import '../Api/Api.dart';
import '../Provider/BookListing.dart';
import '../Widgets/VendorPopup.dart';
import '../Widgets/book_listing.dart';
import '../sidebar.dart';
import 'gotocartscreen.dart';
class Buy extends StatefulWidget {
   Buy({super.key});
  @override
  State<Buy> createState() => _BuyState();
}
class _BuyState extends State<Buy> {
  // late BookListingProvider BookPro ;
  @override
  // void initState() {
  //   BookPro=BookListingProvider();
  //   super.initState();
  // }
  final TextEditingController searchController = TextEditingController();
  final TextEditingController qtyController = TextEditingController();

  final TextEditingController pieceController = TextEditingController();

   final ValueNotifier<double> totalNotifier = ValueNotifier(0.0);

  List<dynamic> bookListing = [];
  List<dynamic> filteredBooks = [];

  void calculateTotal(){
    final qty = double.tryParse(qtyController.text) ?? 0;
    final piece = double.tryParse(pieceController.text) ?? 0;

    totalNotifier.value = qty * piece;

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
      drawer: const Sidebar(),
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
        builder: (context,snapshot) {
          if(snapshot.connectionState==ConnectionState.waiting){
            return Loader(color: Colors.red,
            size: 55,);
          }else if(snapshot.hasData){
            var hasData = snapshot.data;
            List<dynamic> bookListing = [];
            bookListing=hasData!;
            if (bookListing.isNotEmpty){
              return ListView.builder(
                itemCount: filteredBooks.length,
                //itemCount: bookListing.length,
                itemBuilder: (context, index) {
                  final book = filteredBooks[index];
                  final category = filteredBooks[index];
                  final sub_category = filteredBooks[index];
                  //final book = bookListing[index];
                  return Card(
                    color: appColor.buttonColor,
                    // backgroundColor: appColor.backgroundColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    elevation: 2,
                    margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                    child: Row(
                      children: [
                        // Container(
                        //   width: 100,
                        //   height: 140,
                        //
                        //   decoration: BoxDecoration(
                        //
                        //     borderRadius: BorderRadius.circular(5),
                        //     // image: const DecorationImage(
                        //     //   image: AssetImage('assets/sherlock.jpg'),
                        //     //   fit: BoxFit.cover,
                        //     // ),
                        //   ),
                        //   // child: CachedNetworkImage(
                        //   //   imageUrl: book['images'],
                        //   //   placeholder: (context, url) =>Image.asset('assets/book-cover-placeholder.png'),
                        //   //   errorWidget:
                        //   //       (context, url, error) =>
                        //   //           Icon(Icons.error),
                        //   //     fit: BoxFit.cover
                        //   //
                        //   // ),
                        // ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      children: [
                                        const Text(
                                          "Category: ",
                                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                                        ),
                                        Text(
                                          book['category'] ?? '',
                                          style: const TextStyle(fontSize: 14),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(width: 16),
                                    Column(
                                      children: [
                                        const Text(
                                          "Sub: ",
                                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                                        ),
                                        Text(
                                          book['sub_category'] ?? '',
                                          style: const TextStyle(fontSize: 14),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(width: 16),
                                    Column(
                                      children: [
                                        const Text(
                                          "Sub-Sub: ",
                                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                                        ),
                                        Text(
                                          book['sub_sub_category'] ?? '',
                                          style: const TextStyle(fontSize: 14),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                // Text(
                                //   book['title'],
                                //   style: const TextStyle(
                                //     fontWeight: FontWeight.bold,
                                //     fontSize: 18,
                                //   ),
                                // ),

                                // Text(
                                //   'Author: ${book['author_name']}',
                                //   style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
                                // ),

                                // Row(
                                //   children: [
                                //     const Text('Qty: 10', style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
                                //     Text(' | '),
                                //     Text('Price: Rs.${book['price']}', style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
                                //   ],
                                // ),

                                // Text('Genre: ${book['category']}', style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
                                // Text('Edition: ${book['bookedition']}', style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
                                //
                                //  Text('ISBN: ${book['isbn'].toString()}', style:  TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
                                //
                              ],
                            ),
                          ),
                        ),
                        TextButton(

                          onPressed: () {

                            showVendorPopup(context, book["id"]);

                            },
                          child: Padding(
                            padding: const EdgeInsets.all(10),
                            child: Icon(Icons.add_circle_rounded, size: 25,),
                            // Image.asset(
                            //   'assets/Cart.png', width: 80, height: 100,
                            // ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );

            }else{
              return Center(child: Text("No books found"));
            }
          }else{
            return Center(child: Text("No books found"));
          }

        }
      ),
    ),

    Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        width: double.infinity,
        color: appColor.cartBtn,
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: TextButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => GoToCartScreen(
                id: filteredBooks[0]["id"],
                bookId: filteredBooks[0]["id"],
                qty: '',
                //piece: '',
                //price: filteredBooks[0] ,
                price: "", confirmedBooks: {},
              )),
            );
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.shopping_cart, color: Colors.white, size: 28,),
              SizedBox(width: 8),
              Text(
                'Go to Cart >>>>>',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    )

  ],
    ),
    );
  }

   void showVendorPopup(BuildContext context, bookId) => showDialog(
     context: context,
     builder: (context) => VendorPopup(

       bookId: bookId,
       vendorController: TextEditingController(),
       editionController: TextEditingController(),
       qtyController: TextEditingController(),
       pieceController: TextEditingController(),
       totalNotifier: ValueNotifier<double>(0.0),
       onConfirm: () {},
     ),
   );
}
// Padding(
// padding: const EdgeInsets.all(10),
// child: GestureDetector(
// onTap: () {
// showDialog(
// context: context,
// builder: (BuildContext context) {
// return AlertDialog(
// shape: RoundedRectangleBorder(
// borderRadius: BorderRadius.circular(5),
// ),
//
// content: Column(
// mainAxisSize: MainAxisSize.min,
// children: [
//
// Column(
// crossAxisAlignment: CrossAxisAlignment.start,
// children: [
// Text('VENDOR NAME',
// style: TextStyle(fontWeight: FontWeight.bold),),
//
//
// TextField(
//
// decoration: InputDecoration(
//
// filled: true,
//
// focusedBorder: OutlineInputBorder(
// borderRadius: BorderRadius.circular(2),
// borderSide: BorderSide(
// color: appColor.normalTextColor,
// ),
// ),
// enabledBorder: OutlineInputBorder(
// borderRadius: BorderRadius.circular(2),
// borderSide: BorderSide(
// color: Colors.grey,
// ),
// ),
// ),
// cursorColor: const Color(0xFF4895C1),
// ),
// ],
// ),
//
//
// const SizedBox(height: 8),
// Column(
// crossAxisAlignment: CrossAxisAlignment.start,
// children: [
// Text('EDITION',
// style: TextStyle(fontWeight: FontWeight.bold),),
//
//
// TextField(
//
// decoration: InputDecoration(
//
// filled: true,
//
// focusedBorder: OutlineInputBorder(
// borderRadius: BorderRadius.circular(2),
// borderSide: BorderSide(
// color: appColor.normalTextColor,
// ),
// ),
// enabledBorder: OutlineInputBorder(
// borderRadius: BorderRadius.circular(2),
// borderSide: BorderSide(
// color: Colors.grey,
// ),
// ),
// ),
// cursorColor: const Color(0xFF4895C1),
// ),
// ],
// ),
//
// const SizedBox(height: 8),
// Row(
// children: [
//
// Expanded(
// child: Column(
// crossAxisAlignment: CrossAxisAlignment.start,
// children: [
// const Text(
// 'QTY',
// style: TextStyle(fontWeight: FontWeight.bold),
// ),
// const SizedBox(height: 4),
// TextField(
// controller: qtyController,
// decoration: InputDecoration(
// filled: true,
//
// focusedBorder: OutlineInputBorder(
// borderRadius: BorderRadius.circular(2),
// borderSide: BorderSide(
// color: appColor.normalTextColor,
// ),
// ),
// enabledBorder: OutlineInputBorder(
// borderRadius: BorderRadius.circular(2),
// borderSide: BorderSide(
// color: Colors.grey,
// ),
// ),
// ),
// cursorColor: const Color(0xFF4895C1),
// keyboardType: TextInputType.number,
// onChanged: (_) => calculateTotal(),
// ),
// ],
// ),
// ),
//
// const SizedBox(width: 8),
//
//
// Expanded(
// child: Column(
// crossAxisAlignment: CrossAxisAlignment.start,
// children: [
// const Text(
// 'PIECE/UNIT',
// style: TextStyle(fontWeight: FontWeight.bold),
// ),
// const SizedBox(height: 4),
// TextField(
// controller: pieceController,
// decoration: InputDecoration(
// filled: true,
//
// focusedBorder: OutlineInputBorder(
// borderRadius: BorderRadius.circular(2),
// borderSide: BorderSide(
// color: appColor.normalTextColor,
// ),
// ),
// enabledBorder: OutlineInputBorder(
// borderRadius: BorderRadius.circular(2),
// borderSide: BorderSide(
// color: Colors.grey,
// ),
// ),
// ),
// keyboardType: TextInputType.number,
// cursorColor: const Color(0xFF4895C1),
// onChanged: (_) => calculateTotal(),
// ),
// ],
// ),
// ),
// ],
// ),
// const SizedBox(height: 8),
// Column(
// crossAxisAlignment: CrossAxisAlignment.start,
// children: [
// Text('TOTAL',
// style: TextStyle(fontWeight: FontWeight.bold),),
//
//
// const SizedBox(height: 4),
// ValueListenableBuilder<double>(
// valueListenable: totalNotifier,
// builder: (context, total, child) {
// return Container(
// width: double.infinity,
// padding: EdgeInsets.all(20),
// // padding: const EdgeInsets.symmetric(
// //     horizontal: 85, vertical: 15),
// decoration: BoxDecoration(
// border: Border.all(color: Colors.grey),
// borderRadius: BorderRadius.circular(2),
// ),
// child: Text(
// 'Rs. ${total.toStringAsFixed(2)}',
// style: const TextStyle(fontSize: 16,
// fontWeight: FontWeight.bold),
// ),
// );
// }
// ),
//
// ],
// ),
//
//
// ],
//
// ),
// actions: [
// Align(
// alignment: Alignment.bottomCenter,
// child: Container(
// width: double.infinity,
// color: appColor.textColor,
// padding: const EdgeInsets.symmetric(vertical: 8),
// child: TextButton(
// onPressed: () {
// Navigator.push(context, MaterialPageRoute(builder: (context)=>Buy()));
//
// },
// child: Row(
// mainAxisAlignment: MainAxisAlignment.center,
// children: [
//
// SizedBox(width: 5),
// Text(
// 'CONFIRM',
// style: TextStyle(
// color: Colors.white,
// fontSize: 20,
// fontWeight: FontWeight.bold,
// ),
// ),
// ],
// ),
// ),
// ),
// )
// ],
// );
// },
// );
// },
// child: Image.asset(
// 'assets/Cart.png', width: 80, height: 100,
// ),
// ),
// ),