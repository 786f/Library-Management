


import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:library_management_system/Screens/sellgotocart.dart';
import 'package:library_management_system/Widgets/ProgressInTextBox.dart';
import 'package:provider/provider.dart';


import '../Api/Api.dart';
import '../Provider/VendorProvider.dart';
import '../Provider/client_signup.dart';
import '../Utils/colors.dart';

class SellPopup extends StatefulWidget {

  final TextEditingController qtyController;
  final TextEditingController pieceController;
  final ValueNotifier<double> totalNotifier;
  final VoidCallback onConfirm;
  final String bookId;
  final String id;



  const SellPopup({
    Key? key,

    required this.qtyController,
    required this.pieceController,
    required this.totalNotifier,
    required this.onConfirm,
    required this.bookId,
    required this.id,

  }) : super(key: key);



  @override
  State<SellPopup> createState() => _SellPopupState();
}

class _SellPopupState extends State<SellPopup> {
  List<dynamic> menuNames = [];

  void calculateTotal() {
    double qty = double.tryParse(widget.qtyController.text) ?? 0;
    double piece = double.tryParse(widget.pieceController.text) ?? 0;
    widget.totalNotifier.value = qty * piece;
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ClientSignUpProvider>(context, listen: false).fetchClientNames();
      Provider.of<VendorProvider>(context, listen: false).fetchVendorList();
    });
  }

  @override
  Widget build(BuildContext context) {

    List<dynamic> menuNames = [];
   // final clientProvider = Provider.of<ClientSignUpProvider>(context, listen: false);


   // clientProvider.fetchClientNames();



    final appColor = AppColor();

    String? selectedClient;
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(5),
      ),

  content:
  Column(
    mainAxisSize: MainAxisSize.min,
    children: [

      Consumer<ClientSignUpProvider>(
        builder: (context, pro, __) {
          if (pro.clientLoading) {
            return LoadingMessageWidget(message: 'Please Wait', isLoading: true);
          } else {
            List<String> clientNames = pro.clientList.map((item) => item["name"] ?? "").toList();
            List<String> menuNames =pro.vendorsList.map((item) => item["name"] ?? "").toList();

            return DropdownSearch<String>(
              items: clientNames,

              //items: clientNames,
              selectedItem: selectedClient ?? (clientNames.isNotEmpty ? clientNames.last : null),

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

              // dropdownButtonProps: DropdownButtonProps(
              //   icon: Icon(Icons.arrow_drop_down),
              // ),

              onChanged: (String? value) {
                Api.BookListing();
                List<dynamic> bookListing = [];

                if (value != null) {
                  String? selectedClientId = pro.clientList
                      .firstWhere((client) => client['name'] == value, orElse: () => {})['id'];
                  pro.setclientId(selectedClientId);
                  //selectedClientId = value;

                  print("$selectedClientId");
                }

                var selectedBook = bookListing.firstWhere(
                      (book) => book['name'] == value,
                  orElse: () => {},

                );
                print(bookListing);

                if (selectedBook.isNotEmpty && selectedBook.containsKey('v_id')) {
                  String? selectedVendorId = selectedBook['v_id'];
                  pro.setvendorId(selectedVendorId);
                  print("Auto-selected Vendor ID: $selectedVendorId");
                }

              },
            );
          }
        },
      ),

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
            child: Consumer<ClientSignUpProvider>(
              builder: (cntx, pro, __) {
                return pro.isLoading
                    ? const Center(
                  child: SpinKitFadingCircle(
                    color: Colors.black,
                    size: 50.0,
                  ),
                )
                    : TextButton(
                  // onPressed: () {
                  //   Navigator.push(context, MaterialPageRoute(builder: (context)=>SellGoToCart(id: '', bookId: '', qty: '', piece: '',)));
                  //   //Navigator.push(context, MaterialPageRoute(builder: (context)=>SellGoToCart(id: '', bookId: "", qty: '', piece: '')));
                  // },
                  onPressed: () async {
                    double quantity =
                        double.tryParse(widget.qtyController.text) ?? 0;
                    double piece =
                        double.tryParse(widget.pieceController.text) ?? 0;
                    double totalPrice = quantity * piece;



                    print({
                      'b_id': widget.bookId,
                      'v_id': widget.id,
                      //'v_id': pro.getvendorId,
                      'qty': quantity.toString(),
                      'price': totalPrice.toString(),
                      'cl_id': pro.getclientId,
                    });

                    try {


                      var response = await Api.SellBook({
                        'b_id': widget.bookId,
                        'v_id': widget.id,
                        //'v_id': pro.getvendorId,
                        'qty': quantity.toString(),
                        'price': totalPrice.toString(),
                        'cl_id': pro.getclientId,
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
