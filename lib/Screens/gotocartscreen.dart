import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:library_management_system/Provider/book_provider.dart';
import 'package:library_management_system/Screens/add_to_cart_screen.dart';
import 'package:library_management_system/Utils/colors.dart';
import 'package:provider/provider.dart';
import '../Api/Api.dart';
import '../Provider/VendorProvider.dart';
import '../Provider/cartProvider.dart';
import '../Provider/client_signup.dart';
import '../sidebar.dart';

class GoToCartScreen extends StatefulWidget {
  final String bookId;
  final String id;
  final String qty;
  final String price;
  final Map<String, dynamic> confirmedBooks;
  //final String price;

  GoToCartScreen(
      {super.key,
        required this.confirmedBooks,
      required this.bookId,
      required this.id,
      required this.qty,
      required this.price});

  @override
  State<GoToCartScreen> createState() => _GoToCartScreenState();
}

class _GoToCartScreenState extends State<GoToCartScreen> {
  final TextEditingController searchController = TextEditingController();
  final TextEditingController qtyController = TextEditingController();
  final TextEditingController discountController = TextEditingController();
  final TextEditingController finalController = TextEditingController();



  Map<int, BookInputModel> inputControllers = {};

  List<dynamic> bookListing = [];
  List<dynamic> filteredBooks = [];

  final Map<int, ValueNotifier<int>> quantityMap = {};

  final ValueNotifier<double> totalPriceNotifier = ValueNotifier(0.0);
  final discountPercentController = TextEditingController();
  final discountAmountController = TextEditingController();
  final totalAmountAfterDiscount = ValueNotifier<double>(0.0);
  final double price=0;

  //var confirmedBooks;



  double updateTotalPrice(List<dynamic> bookListing) {
    double total = 0;
    for (int index = 0; index < bookListing.length; index++) {
      if (quantityMap.containsKey(index)) {
        int quantity = quantityMap[index]!.value;
        double price =
            double.tryParse(bookListing[index]['price'].toString()) ?? 0;
        total += price * quantity;
      }
    }
    return total;
  }

  void updateTotalPriceNotifier(List<dynamic> bookListing) {
    totalPriceNotifier.value = updateTotalPrice(bookListing);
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
  // void recalculateTotals() {
  //   double sum = 0.0;
  //
  //   for (var ctrl in inputControllers.values) {
  //     final finalValue = double.tryParse(ctrl.finalController.text) ?? 0.0;
  //     sum += finalValue;
  //   }
  //
  //   totalPriceNotifier.value = sum;
  //
  //   final discountPercent = double.tryParse(discountPercentController.text);
  //   if (discountPercent != null) {
  //     final discountAmount = (sum * discountPercent / 100);
  //     discountAmountController.text = discountAmount.toStringAsFixed(2);
  //     totalAmountAfterDiscount.value = sum - discountAmount;
  //   } else {
  //     discountAmountController.text = '0.00';
  //     totalAmountAfterDiscount.value = sum;
  //   }
  // }

  late final Map<String, dynamic> confirmedBooks;
  @override
  void initState() {
    super.initState();
    fetchBooks();
    Map<String, dynamic> confirmedBooks= {};
    confirmedBooks = widget.confirmedBooks ?? {};
    qtyController.text = '';

    searchController.addListener(() {
      _filterBooks(searchController.text);
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ClientSignUpProvider>(context, listen: false).fetchClientNames();

    });
  }


  @override
  void dispose() {

    qtyController.dispose();
    discountController.dispose();
    finalController.dispose();
    super.dispose();
  }


//  final Map<String, dynamic> confirmedBooks;


  // void addConfirmedBook(Map<String, dynamic> bookData) {
  //   confirmedBooks.add(bookData);
  //
  // }
  // void setupListeners(int index, double price, BookInputModel model) {
  //   void updateFinal() {
  //     final qty = int.tryParse(model.qtyController.text) ?? 0;
  //     final discountPercent = double.tryParse(model.discountController.text) ?? 0.0;
  //
  //     final total = qty * price;
  //     final discountAmount = total * (discountPercent / 100);
  //     final finalValue = total - discountAmount;
  //
  //     model.finalController.text = finalValue.isNaN || finalValue < 0
  //         ? '0.00'
  //         : finalValue.toStringAsFixed(2);
  //
  //     recalculateTotals();
  //   }
  //
  //   model.qtyController.removeListener(updateFinal);
  //   model.discountController.removeListener(updateFinal);
  //   model.qtyController.addListener(updateFinal);
  //   model.discountController.addListener(updateFinal);
  // }

  void setupListeners(int index, double price, BookInputModel model) {
    void updateFinal() {
      final qty = int.tryParse(model.qtyController.text) ?? 0;
      final discountPercent = double.tryParse(model.discountController.text) ?? 0.0;

      final total = qty * price;
      final discountAmount = total * (discountPercent / 100);
      final finalValue = total - discountAmount;
      print("finalValue: ${qty}");

      model.finalController.text = finalValue.isNaN || finalValue < 0
          ? '0.00'
          : finalValue.toStringAsFixed(2);

      recalculateTotals();
    }


    model.qtyController.removeListener(updateFinal);
    model.discountController.removeListener(updateFinal);


    model.qtyController.addListener(updateFinal);
    model.discountController.addListener(updateFinal);


    updateFinal();
  }

  void recalculateTotals() {
    double sum = 0.0;

    for (var entry in inputControllers.entries) {
      final finalValue = double.tryParse(entry.value.finalController.text) ?? 0.0;
      sum += finalValue;
    }

    totalPriceNotifier.value = sum;

    final discountPercent = double.tryParse(discountPercentController.text) ?? 0.0;
    final discountAmount = sum * (discountPercent / 100);
    discountAmountController.text = discountAmount.toStringAsFixed(2);
    totalAmountAfterDiscount.value = sum - discountAmount;
  }


  @override
  Widget build(BuildContext context) {
 
    final appColor = AppColor();
    final bookListProvider = Provider.of<BookProvider>(context);
    dynamic confirmedBooks;
    confirmedBooks.forEach((bookId, book) {
      print('Book ID: $bookId');
      print('Qty: ${book['quantity']}');
      print('Price: ${book['price']}');
    });
    
    return Scaffold(
      drawer: const Sidebar(),
      appBar: AppBar(
        backgroundColor: Header.backgroundColor,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              'Buy Books',
              style: TextStyle(
                color: appColor.buttonColor,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: 16),
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: SizedBox(
                height: 30,
                width: 120,
                child: TextField(
                  controller: searchController,
                  decoration: InputDecoration(
                    hintText: 'Search',
                    filled: true,
                    fillColor: appColor.backgroundColor,
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 15, vertical: 2),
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
        FutureBuilder<Map<String, dynamic>>(
      future: Future.value(Provider.of<CartProvider>(context).getConfirmedBooksMap()),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text("Error: ${snapshot.error}"));
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text("No books in cart"));
        }

        final confirmedBooks = snapshot.data!;
        final bookIds = confirmedBooks.keys.toList();

        return ListView(
          padding: const EdgeInsets.only(bottom: 300),
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              color: Colors.grey.shade300,
              child: Row(
                children: const [
                  Expanded(flex: 3, child: Text("Book Title", style: TextStyle(fontWeight: FontWeight.bold))),
                  SizedBox(width: 20),
                  Expanded(flex: 3, child: Text("Qty", style: TextStyle(fontWeight: FontWeight.bold))),
                  SizedBox(width: 10),
                  Expanded(flex: 3, child: Text("Discount", style: TextStyle(fontWeight: FontWeight.bold))),
                  SizedBox(width: 10),
                  Expanded(flex: 3, child: Text("Final", style: TextStyle(fontWeight: FontWeight.bold))),
                ],
              ),
            ),
            const Divider(height: 1),

            ...List.generate(bookIds.length, (index) {

              final bookId = bookIds[index];
              final book = confirmedBooks[bookId];
              final double price = double.tryParse(book['price'].toString()) ?? 0.0;

              print('book[price]: ${book[price]}');
              print('price: $price');
              inputControllers.putIfAbsent(index, () => BookInputModel());
              final model = inputControllers[index]!;


              model.qtyController.text = book['quantity'].toString();
              print(model.qtyController.text );
           //   print(total);

              setupListeners(index, price, model);

              String subjectName = 'Book $bookId';
              final matchingBook = bookListing.firstWhere(
                    (b) => b['id'].toString() == bookId.toString(),
                orElse: () => null,
              );
              if (matchingBook != null) {
                subjectName = matchingBook['subject'] ?? subjectName;
              }

              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        subjectName,
                        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      flex: 3,
                      child: SizedBox(
                        height: 36,
                        child: TextField(
                          controller: model.qtyController,
                          keyboardType: TextInputType.number,
                          style: const TextStyle(fontSize: 12),
                          decoration: const InputDecoration(
                            hintText: 'Qty',
                            border: OutlineInputBorder(),
                            isDense: true,
                            contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      flex: 3,
                      child: SizedBox(
                        height: 36,
                        child: TextField(
                          controller: model.discountController,
                          keyboardType: TextInputType.number,
                          style: const TextStyle(fontSize: 12),
                          decoration: const InputDecoration(
                            hintText: 'Dis',
                            suffix: Text('%'),
                            border: OutlineInputBorder(),
                            contentPadding: EdgeInsets.symmetric(horizontal: 5, vertical: 4),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      flex: 3,
                      child: SizedBox(
                        height: 36,
                        child: TextField(
                          controller: model.finalController,
                          readOnly: true,
                          style: const TextStyle(fontSize: 12),
                          decoration: const InputDecoration(
                            prefix: Text('₹ '),
                            hintText: 'Final',
                            border: OutlineInputBorder(),
                            contentPadding: EdgeInsets.symmetric(horizontal: 5, vertical: 4),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),

            // ...List.generate(bookIds.length, (index) {
            //   final bookId = bookIds[index];
            //   final book = confirmedBooks[bookId];
            //   final double price = double.tryParse(book['price'].toString()) ?? 0.0;
            //
            //   inputControllers.putIfAbsent(index, () => BookInputModel());
            //   final model = inputControllers[index]!;
            //
            //
            //   model.qtyController.text = book['quantity'].toString();
            //
            //
            //   final qty = int.tryParse(model.qtyController.text) ?? 0;
            //   final discountPercent = double.tryParse(model.discountController.text) ?? 0.0;
            //
            //   final total = qty * price;
            //   final discountAmount = total * (discountPercent / 100);
            //   final finalValue = total - discountAmount;
            //   final finalText = finalValue.isNaN || finalValue < 0 ? '0.00' : finalValue.toStringAsFixed(2);
            //   model.finalController.text = finalText;
            //
            //
            //   print('QTY: ${model.qtyController.text}');
            //   print('FINAL: ${model.finalController.text}');
            //
            //
            //   //setupListeners(index, price, model);
            //
            //
            //   String subjectName = 'Book $bookId';
            //   final matchingBook = bookListing.firstWhere(
            //         (b) => b['id'].toString() == bookId.toString(),
            //     orElse: () => null,
            //   );
            //   if (matchingBook != null) {
            //     subjectName = matchingBook['subject'] ?? subjectName;
            //   }
            //
            //
            //   return Padding(
            //     padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            //     child: Row(
            //       children: [
            //         Expanded(
            //           flex: 2,
            //           child: Text(
            //             subjectName,
            //             style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            //           ),
            //         ),
            //         const SizedBox(width: 15),
            //         Expanded(
            //           flex: 3,
            //           child: SizedBox(
            //             height: 36,
            //             child: TextField(
            //               controller: model.qtyController,
            //               keyboardType: TextInputType.number,
            //               style: const TextStyle(fontSize: 12),
            //               decoration: const InputDecoration(
            //                 hintText: 'Qty',
            //                 border: OutlineInputBorder(),
            //                 isDense: true,
            //                 contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            //               ),
            //             ),
            //           ),
            //         ),
            //         const SizedBox(width: 10),
            //         Expanded(
            //           flex: 3,
            //           child: SizedBox(
            //             height: 36,
            //             child: TextField(
            //               controller: model.discountController,
            //               keyboardType: TextInputType.number,
            //               style: const TextStyle(fontSize: 12),
            //               decoration: const InputDecoration(
            //                 hintText: 'Dis',
            //                 suffix: Text('%'),
            //                 border: OutlineInputBorder(),
            //                 contentPadding: EdgeInsets.symmetric(horizontal: 5, vertical: 4),
            //               ),
            //             ),
            //           ),
            //         ),
            //         const SizedBox(width: 10),
            //         Expanded(
            //           flex: 3,
            //           child: SizedBox(
            //             height: 36,
            //             child: TextField(
            //               controller: model.finalController,
            //               readOnly: true,
            //               style: const TextStyle(fontSize: 12),
            //               decoration: const InputDecoration(
            //                 prefix: Text('₹ '),
            //                 hintText: 'Final',
            //                 border: OutlineInputBorder(),
            //                 contentPadding: EdgeInsets.symmetric(horizontal: 5, vertical: 4),
            //               ),
            //             ),
            //           ),
            //         ),
            //       ],
            //     ),
            //   );
            // }),



          ],
        );
      },
      ),





        Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 290,
              width: double.infinity,
              color: appColor.buttonColor,
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'ORDER SUMMARY',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      '20 September 2025',
                      style: TextStyle(
                        color: Colors.black54,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    ValueListenableBuilder<double>(
                      valueListenable: totalPriceNotifier,
                      builder: (context, total, _) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Sub Total',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  '₹${total.toStringAsFixed(2)}',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),


                            const SizedBox(height: 8),


                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Discount',
                                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(width: 10),

                                SizedBox(
                                  width: 80,
                                  child: TextField(
                                    controller: discountPercentController,
                                    keyboardType: TextInputType.number,
                                    decoration: const InputDecoration(
                                      hintText: '10%',
                                      suffix: Text('%'),
                                      contentPadding: EdgeInsets.symmetric(horizontal: 5, vertical: 4),
                                    ),
                                    onChanged: (_) {
                                      final subtotal = totalPriceNotifier.value;
                                      final percent = double.tryParse(discountPercentController.text) ?? 0;
                                      final discount = subtotal * percent / 100;

                                      discountAmountController.text = discount.toStringAsFixed(2);
                                      totalAmountAfterDiscount.value = subtotal - discount;
                                    },
                                  ),
                                ),

                                //const SizedBox(width: 10),

                                // // ₹ Value Display
                                // ValueListenableBuilder<double>(
                                //   valueListenable: totalPriceNotifier,
                                //   builder: (context, subtotal, _) {
                                //     final percent = double.tryParse(discountPercentController.text) ?? 0;
                                //     final discount = subtotal * percent / 100;
                                //
                                //     return Text(
                                //       '₹${discount.toStringAsFixed(0)}',
                                //       style: const TextStyle(fontWeight: FontWeight.bold),
                                //     );
                                //   },
                                // ),
                              ],
                            ),



                            const SizedBox(height: 8),


                            ValueListenableBuilder<double>(
                              valueListenable: totalAmountAfterDiscount,
                              builder: (context, afterDiscount, _) {
                                return Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text('Total',
                                        style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold)),
                                    Text(
                                      '₹${(total - (double.tryParse(discountAmountController.text) ?? 0)).toStringAsFixed(2)}',
                                    ),

                                  ],
                                );
                              },
                            ),

                            Divider(color: appColor.client_btn_color, thickness: 1),
                            const SizedBox(height: 8),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Total Checkout',
                                      style: TextStyle(
                                        color: Colors.black54,
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      '₹${(total - (double.tryParse(discountAmountController.text) ?? 0)).toStringAsFixed(2)}',
                                      style: const TextStyle(
                                        color: Colors.black,
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                                Consumer<ClientSignUpProvider>(
                                  builder: (cntx, pro, __) {
                                    return pro.isLoading
                                        ? const SpinKitFadingCircle(
                                      color: Colors.black,
                                      size: 50.0,
                                    )
                                        : ElevatedButton(
                                      // onPressed: () async {
                                      //   print({
                                      //     'book_id': widget.bookId.toString(),
                                      //     'vendor_id': widget.id.toString(),
                                      //     'qty': quantityMap.values
                                      //         .map((e) => e.value.toString())
                                      //         .join(','),
                                      //     'price': totalPriceNotifier.value
                                      //         .toString(),
                                      //   });
                                      //
                                      //   try {
                                      //     var response =
                                      //     await Api.AddBookStock({
                                      //       'book_id':
                                      //       widget.bookId.toString(),
                                      //       'vendor_id': widget.id.toString(),
                                      //       'qty': quantityMap.values
                                      //           .map(
                                      //               (e) => e.value.toString())
                                      //           .join(','),
                                      //       'price': totalPriceNotifier.value
                                      //           .toString(),
                                      //     }, context);
                                      //
                                      //     if (response['status'] == 1) {
                                      //       Api.AppDialog(
                                      //           context, response['message']);
                                      //
                                      //       print(response);
                                      //       Navigator.pop(context);
                                      //     } else {
                                      //       ScaffoldMessenger.of(context)
                                      //           .showSnackBar(
                                      //         SnackBar(
                                      //             content: Text(response[
                                      //             'message'] ??
                                      //                 'Failed to add stock')),
                                      //       );
                                      //     }
                                      //   } catch (e) {
                                      //     ScaffoldMessenger.of(context)
                                      //         .showSnackBar(
                                      //       SnackBar(
                                      //           content: Text(
                                      //               'An error occurred: $e')),
                                      //     );
                                      //   }
                                      // },
                                      onPressed: () async {

                                        print({
                                          'b_id[0]': widget.bookId.toString(),
                                          //'v_id': pro.vendorsList,
                                          'v_id[0]': widget.id.toString(),
                                          'qty[0]':  quantityMap.values.map((e) => e.value).join(','),
                                          'price[0]': totalPriceNotifier.value,
                                          //'qty': quantity.toString(),
                                          //'price': totalPrice.toString(),
                                          'cl_id[0]': widget.id.toString(),
                                        });

                                        try {


                                          var response = await Api.SellBook({
                                            'b_id': widget.bookId.toString(),

                                            'v_id': widget.id.toString(),
                                            'qty':quantityMap.values.map((e) => e.value.toString()).join(','),
                                            'price': totalPriceNotifier.value.toString(),
                                            'cl_id': widget.id,
                                          }, context);

                                          if (response['status'] == 1) {

                                            Api.AppDialog(context, response['message']);
                                            print(response);
                                            Navigator.pop(context);

                                          } else {
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              SnackBar(
                                                  content: Text(response['message'] ??
                                                      'Failed to add stock')),
                                            );
                                          }
                                        } catch (e) {

                                          ScaffoldMessenger.of(context).showSnackBar(
                                            SnackBar(content: Text('An error occurred: $e')),
                                          );
                                        }
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                        appColor.client_btn_color,
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 20, vertical: 14),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                          BorderRadius.circular(5),
                                        ),
                                        elevation: 5,
                                      ),
                                      child: Text(
                                        'Proceed',
                                        style: TextStyle(
                                          color: appColor.buttonColor,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ],


                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _quantityButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Icon(icon, size: 15, color: Colors.white),
      ),
    );
  }
}

class BookInputModel {
  final TextEditingController qtyController = TextEditingController();
  final TextEditingController discountController = TextEditingController();
  final TextEditingController finalController = TextEditingController();

  void dispose() {
    qtyController.dispose();
    discountController.dispose();
    finalController.dispose();
  }
}
