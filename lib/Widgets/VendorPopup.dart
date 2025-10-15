import 'dart:core';

import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:library_management_system/Provider/VendorProvider.dart';
import 'package:library_management_system/Screens/gotocartscreen.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Api/Api.dart';
import '../Modals/Bookmodal.dart';
import '../Utils/colors.dart';
import 'ProgressInTextBox.dart';

class VendorPopup extends StatefulWidget {
  //final TextEditingController vendorController = TextEditingController();

  final TextEditingController vendorController ;
  final TextEditingController editionController;
  final TextEditingController qtyController;
  final TextEditingController pieceController;
  final ValueNotifier<double> totalNotifier;

  final String bookId;


  final VoidCallback onConfirm;

  const VendorPopup({
    Key? key,
    required this.vendorController,
    required this.editionController,
    required this.qtyController,
    required this.pieceController,
    required this.totalNotifier,
    required this.onConfirm,
    required this.bookId,


  }) : super(key: key);

  @override
  _VendorPopupState createState() => _VendorPopupState();
}



class _VendorPopupState extends State<VendorPopup> {
  String? selectedVendorId;









  void calculateTotal() {
    double qty = double.tryParse(widget.qtyController.text) ?? 0;
    double piece = double.tryParse(widget.pieceController.text) ?? 0;
    widget.totalNotifier.value = qty * piece;
  }
  TextEditingController selectedClasses = TextEditingController();
  @override
  void initState() {
    super.initState();
    loadLastUsedClass();
    List<String> selectedClasses = [];
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<VendorProvider>(context, listen: false).fetchVendorList();
    });
  }
  void loadLastUsedClass() async {
    final prefs = await SharedPreferences.getInstance();
    final savedClass = prefs.getString('last_used_class');
    if (savedClass != null) {
      selectedClasses.text = savedClass;
    }
  }

  @override

  Widget build(BuildContext context) {
    TextEditingController selectedClasses = TextEditingController();


    final dropDownKey = GlobalKey<DropdownSearchState>();
    final appColor = AppColor();

    List<BookList>? bookList;
    String? selectedVendor;
    String? selectedVendorId;
    String? _selectedVendorId;



    final vendorProvider= Provider.of<VendorProvider>(context, listen: false);
    vendorProvider.fetchVendorList();


    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(5),
      ),
      content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Consumer<VendorProvider>(
              builder: (context,pro,__) {
                if (pro.vendorLoading) {
                  return LoadingMessageWidget(message: 'Please Wait', isLoading: true);
                }
                else {
                  List<String> menuNames =pro.vendorsList.map((item) => item["name"] ?? "").toList();
                  print(pro.vendorsList);
                  return
                    DropdownSearch<String>(
                     // key: dropDownKey,
                      items:  menuNames,
                      selectedItem: selectedVendorId ?? (menuNames.isNotEmpty ? menuNames.firstOrNull : null),
                      //selectedItem: 'Menu',

                      popupProps: PopupProps.menu(
                        showSearchBox: true,
                        searchFieldProps: TextFieldProps(
                          decoration: InputDecoration(
                            labelText: "Search...",
                            border: OutlineInputBorder(),
                          ),
                        ),
                        fit: FlexFit.tight,
                      ),
                      onChanged: (String? value) {

                        if (value != null) {
                          String? selectedVendorId = pro.vendorsList
                              .firstWhere((vendor) => vendor['name'] == value, orElse: () => {})['id'];
                          pro.setvendorId(selectedVendorId);
                          selectedVendorId = value;

                          //print("$selectedVendorId");
                        }
                      },


                    );



                }
              }
            ),
           // buildTextField('VENDOR NAME', widget.vendorController),
           //  const   SizedBox(height: 8),
           //  buildTextField('EDITION', widget.editionController),
            const   SizedBox(height: 8),
            buildTextField1('CLASSES', selectedClasses),
            const SizedBox(height: 8),

            Row(
              children: [
                Expanded(child: buildNumberField('QTY', widget.qtyController)),
                const SizedBox(width: 8),
                Expanded(child: buildNumberField('PIECE/UNIT', widget.pieceController)),
              ],
            ),
            const SizedBox(height: 8),
            buildTotalDisplay(),
          ],
        ),

      actions: [
        Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            width: double.infinity,
            color: appColor.textColor,
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Consumer<VendorProvider>(
              builder: (cntx, pro, __) {
                return pro.vendorLoading
                    ? const Center(
                  child: SpinKitFadingCircle(
                    color: Colors.black,
                    size: 50.0,
                  ),
                )
                    : TextButton(
                  // onPressed: () {
                  //   //Navigator.push(context, MaterialPageRoute(builder: (context)=>GoToCartScreen(bookId: '', id: '', qty: '', piece: '',)));
                  // },
                  onPressed: () async {
                    double quantity =
                        double.tryParse(widget.qtyController.text) ?? 0;
                    double piece =
                        double.tryParse(widget.pieceController.text) ?? 0;
                    double totalPrice = quantity * piece;



                    print({
                      'book_id': widget.bookId,
                      'vendor_id': pro.getvendorId,
                      'qty': quantity.toString(),
                      'price': totalPrice.toString(),
                    });

                    try {


                      var response = await Api.AddBookStock({
                        'book_id': widget.bookId,
                        'vendor_id': pro.getvendorId,
                        'qty': quantity.toString(),
                        'price': totalPrice.toString(),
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
                  child: const Text(
                    'CONFIRM',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                );
              },
            ),
          ),
        )
      ],

    );
  }

  Widget buildTextField(String label, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        TextField(
          controller: controller,
          decoration: InputDecoration(
            filled: true,
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(2),
              borderSide: const BorderSide(color: Colors.blue),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(2),
              borderSide: const BorderSide(color: Colors.grey),
            ),
          ),
          cursorColor: const Color(0xFF4895C1),
        ),
      ],
    );
  }
  Widget buildTextField1(String label, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        TextField(
          controller: controller,
          decoration: InputDecoration(
            filled: true,
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(2),
              borderSide: const BorderSide(color: Colors.blue),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(2),
              borderSide: const BorderSide(color: Colors.grey),
            ),
          ),
          cursorColor: const Color(0xFF4895C1),
        ),
      ],
    );
  }

  Widget buildNumberField(String label, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            filled: true,
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(2),
              borderSide: const BorderSide(color: Colors.blue),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(2),
              borderSide: const BorderSide(color: Colors.grey),
            ),
          ),
          cursorColor: const Color(0xFF4895C1),
          onChanged: (_) => calculateTotal(),
        ),
      ],
    );
  }

  Widget buildTotalDisplay() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'TOTAL',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        ValueListenableBuilder<double>(
          valueListenable: widget.totalNotifier,
          builder: (context, total, child) {
            return Container(
              width: double.infinity,
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(2),
              ),
              child: Center(
                child: Text(
                  'Rs. ${total.toStringAsFixed(2)}',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}






