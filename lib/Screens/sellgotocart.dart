import 'dart:ffi';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:library_management_system/Provider/book_provider.dart';
import 'package:library_management_system/Utils/colors.dart';
import 'package:provider/provider.dart';
import '../Api/Api.dart';
import '../Loader.dart';
import '../Provider/client_signup.dart';
import '../Widgets/ProgressInTextBox.dart';
import '../sidebar.dart';

class SellGoToCart extends StatefulWidget {

  final String bookId;
  final String id;
  final String qty;
  final String piece;
  //final String price;



  SellGoToCart({super.key,
    required this.id,
    required this.bookId,
    required this.qty,
    required this.piece,
    //required this.price,
  });


  @override
  State<SellGoToCart> createState() => _SellGoToCartState();
}

class _SellGoToCartState extends State<SellGoToCart> {

  final TextEditingController name = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController address = TextEditingController();
  final TextEditingController phoneNumber = TextEditingController();

  final Map<int, ValueNotifier<int>> quantityMap = {};



  final ValueNotifier<double> totalPriceNotifier = ValueNotifier(0.0);
  final discountPercentController = TextEditingController();
  final discountAmountController = TextEditingController();
  final totalAmountAfterDiscount = ValueNotifier<double>(0.0);
  final double pricePerUnit = 0;


  List<dynamic> bookListing = [];
  List<dynamic> filteredBooks = [];






  @override
  void dispose() {
    name.dispose();
    email.dispose();
    address.dispose();
    phoneNumber.dispose();
    super.dispose();
  }

  Map<int, BookInputModel> inputControllers = {};

  void incrementQuantity(int index, List<dynamic> bookListing) {
    quantityMap[index]!.value++;
    updateTotalPriceNotifier(bookListing);
  }

  void decrementQuantity(int index, List<dynamic> bookListing) {
    if (quantityMap[index]!.value > 0) {
      quantityMap[index]!.value--;
      updateTotalPriceNotifier(bookListing);
    }
  }

  double updateTotalPrice(List<dynamic> bookListing) {
    double total = 0;
    for (int index = 0; index < bookListing.length; index++) {
      if (quantityMap.containsKey(index)) {
        int quantity = quantityMap[index]!.value;
        double price = double.tryParse(bookListing[index]['price'].toString()) ?? 0;
        total += price * quantity;
      }
    }
    return total;
  }

  void updateTotalPriceNotifier(List<dynamic> bookListing) {
    totalPriceNotifier.value = updateTotalPrice(bookListing);
  }


  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ClientSignUpProvider>(context, listen: false).fetchClientNames();
    });
  }


  @override
  Widget build(BuildContext context) {

    final appColor = AppColor();
    final bookListProvider = Provider.of<BookProvider>(context);
    String? selectedClient;

    return Scaffold(
      drawer: const Sidebar(),
      appBar: AppBar(
        backgroundColor: Header.backgroundColor,
        title: Text(
          'Sell Books',
          style: TextStyle(
            color: appColor.buttonColor,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: ElevatedButton(
              onPressed: () => _showAddClientDialog(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: appColor.backgroundColor,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
              child: const Text("+ Add Client"),
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          FutureBuilder<List<dynamic>>(
            future: Api.BookListing(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              } else if (snapshot.hasError) {
                return Center(child: Text("Error: ${snapshot.error}"));
              } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return const Center(child: Text("No books available"));
              }

              List<dynamic> bookListing = snapshot.data!;

              List<dynamic> filteredBooks = bookListing;

              return Column(
                children: [
                  Container(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    color: Colors.grey.shade300,
                    child: Row(
                      children: const [
                        Expanded(
                            flex: 3,
                            child: Text("Book Title",
                                style: TextStyle(fontWeight: FontWeight.bold))),
                        SizedBox(width: 20),
                        Expanded(
                            flex: 3,
                            child: Text("Qty",
                                style: TextStyle(fontWeight: FontWeight.bold))),
                        SizedBox(width: 10),
                        Expanded(
                            flex: 3,
                            child: Text("Discount",
                                style: TextStyle(fontWeight: FontWeight.bold))),
                        SizedBox(width: 10),
                        Expanded(
                            flex: 3,
                            child: Text("Final",
                                style: TextStyle(fontWeight: FontWeight.bold))),
                      ],
                    ),
                  ),
                  const Divider(height: 1),
                  Expanded(
                    child: ListView.builder(
                      itemCount: filteredBooks.length,
                      itemBuilder: (context, index) {
                        final book = filteredBooks[index];
                        final pricePerUnit = book['price'] ?? 0;

                        // final book = filteredBooks[index];
                        final price =
                            double.tryParse(book['price'].toString()) ?? 0.0;

                        inputControllers.putIfAbsent(
                            index, () => BookInputModel());
                        final model = inputControllers[index]!;

                        model.qtyController.addListener(() {
                          final qty =
                              int.tryParse(model.qtyController.text) ?? 0;
                          final discount =
                              double.tryParse(model.discountController.text) ??
                                  0.0;
                          final total = (qty * price) - discount;
                          model.finalController.text = total.toStringAsFixed(2);
                        });

                        model.discountController.addListener(() {
                          final qty =
                              int.tryParse(model.qtyController.text) ?? 0;
                          final discount =
                              double.tryParse(model.discountController.text) ??
                                  0.0;
                          final total = (qty * price) - discount;
                          model.finalController.text = total.toStringAsFixed(2);
                        });

                        double sum = 0.0;
                        for (var ctrl in inputControllers.values) {
                          final finalValue =
                              double.tryParse(ctrl.finalController.text) ?? 0.0;
                          sum += finalValue;
                        }
                        totalPriceNotifier.value = sum;

                        final discountPercent =
                        double.tryParse(discountPercentController.text);
                        if (discountPercent != null) {
                          final discountAmount = (totalPriceNotifier.value *
                              discountPercent /
                              100);
                          discountAmountController.text =
                              discountAmount.toStringAsFixed(2);
                          totalAmountAfterDiscount.value =
                              totalPriceNotifier.value - discountAmount;
                        }
                        discountPercentController.addListener(() {
                          final percent =
                          double.tryParse(discountPercentController.text);
                          if (percent != null) {
                            final discountValue =
                            (totalPriceNotifier.value * percent / 100);
                            discountAmountController.text =
                                discountValue.toStringAsFixed(2);
                            totalAmountAfterDiscount.value =
                                totalPriceNotifier.value - discountValue;
                          }
                        });

                        quantityMap.putIfAbsent(index, () => ValueNotifier(0));


                        return Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          child: Row(
                            children: [
                              Expanded(
                                flex: 2,
                                child: Text(
                                  book['title'] ?? '',
                                  style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold),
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
                                      hintStyle: TextStyle(fontSize: 12),
                                      isDense: true,
                                      contentPadding: EdgeInsets.symmetric(
                                          horizontal: 8, vertical: 8),
                                      border: OutlineInputBorder(),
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
                                      hintStyle: TextStyle(fontSize: 12),
                                      border: OutlineInputBorder(),
                                      contentPadding: EdgeInsets.symmetric(
                                          horizontal: 5, vertical: 4),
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
                                    style: const TextStyle(fontSize: 12),
                                    readOnly: true,
                                    decoration: const InputDecoration(
                                      hintText: 'Final',
                                      prefix: Text('₹ '),
                                      hintStyle: TextStyle(fontSize: 12),
                                      border: OutlineInputBorder(),
                                      contentPadding: EdgeInsets.symmetric(
                                          horizontal: 5, vertical: 4),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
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
                                      onPressed: () async {

                                        pro.clientList.map((item) => item["name"] ?? "").toString();
                                        pro.vendorsList.map((item) => item["id"] ?? "").toString();

                                        print({
                                          'b_id': widget.bookId,
                                          //'v_id': pro.vendorsList,
                                          'v_id': widget.id,
                                          'qty':  quantityMap.values.map((e) => e.value.toString()).join(','),
                                          'price': totalPriceNotifier.value.toString(),
                                          //'qty': quantity.toString(),
                                          //'price': totalPrice.toString(),
                                          'cl_id': pro.getclientId,
                                        });

                                        try {


                                          var response = await Api.SellBook({
                                            //bookId: bookListing[0]["id"];
                                            'b_id': widget.bookId,

                                            'v_id': widget.id,
                                            'qty':quantityMap.values.map((e) => e.value.toString()).join(','),
                                            'price': totalPriceNotifier.value.toString(),
                                            'cl_id': pro.getclientId,
                                          }, context);

                                          if (response['status'] == 1) {

                                            Api.AppDialog(context, response['message']);
                                            print(response);
                                            Navigator.pop(context);

                                          } else {
                                            Api.AppDialog(context, response['message']);
                                            // ScaffoldMessenger.of(context).showSnackBar(
                                            //   SnackBar(
                                            //       content: Text(response['message'] ??
                                            //           'Failed to add stock')),
                                            // );
                                          }
                                        } catch (e) {

                                          ScaffoldMessenger.of(context).showSnackBar(
                                            SnackBar(content: Text('An error occurred: $e')),
                                          );
                                        }
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: appColor.client_btn_color,
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 20, vertical: 14),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(5),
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

  // void updateTotalPrice(List<dynamic> bookListing) {
  //   double total = 0;
  //   quantityMap.forEach((index, notifier) {
  //     total += (notifier.value * (bookListing[index]['price'] ?? 0));
  //   });
  //   totalPriceNotifier.value = total;
  // }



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

  void _showAddClientDialog(BuildContext context) {
    final appColor = AppColor();
    final clientProvider = Provider.of<ClientSignUpProvider>(context, listen: false);


    clientProvider.fetchClientNames();

    String? selectedClient;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Add Client',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: appColor.textColor),
                  ),
                  const SizedBox(height: 10),




                  const SizedBox(height: 10),
                  _buildTextField(controller: name, hintText: "User Name", icon: Icons.person),
                  const SizedBox(height: 10),
                  _buildTextField(controller: email, hintText: "E-mail", icon: Icons.email, keyboardType: TextInputType.emailAddress),
                  const SizedBox(height: 10),
                  _buildTextField(controller: address, hintText: "Address", icon: Icons.location_on),
                  const SizedBox(height: 10),
                  _buildTextField(controller: phoneNumber, hintText: "Phone Number", icon: Icons.phone, keyboardType: TextInputType.phone),
                ],
              ),
              actions: [
                Consumer<ClientSignUpProvider>(
                    builder: (cntx,pri,__) {
                      return
                        pri.isLoading?
                        Loader(color:Colors.black,
                          size: 44,):
                        ElevatedButton(
                          onPressed: () async{
                            pri.setLoading(true);
                            Map<String,dynamic>AddClient={
                              'name':name.text,
                              'email':email.text,
                              'address':address.text,
                              'p_number':phoneNumber.text,
                            };
                            Api.AddClient(AddClient,context);

                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: appColor.client_btn_color,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 80, vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 5,
                          ),

                          child: const Text(
                            "Add Client",
                            style: TextStyle(fontSize: 18, color: Colors.white),
                          ),
                        );
                    }
                ),
              ],
            );
          },
        );
      },
    );
  }



  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    required IconData icon,
    bool obscureText = false,
    TextInputType keyboardType = TextInputType.text,
  }) {
    final appColor = AppColor();
    return TextField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: appColor.client_btn_color),
        hintText: hintText,
        hintStyle: TextStyle(color: appColor.client_btn_color),
        filled: true,
        fillColor: Colors.white.withOpacity(0.1),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: BorderSide(color: appColor.client_btn_color.withOpacity(0.5)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: BorderSide(color: appColor.client_btn_color),
        ),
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

