import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:multi_select_flutter/chip_display/multi_select_chip_display.dart';
import 'package:provider/provider.dart';

import '../Api/Api.dart';
import '../Provider/VendorProvider.dart';
import '../Provider/book_provider.dart';
import '../Provider/cartProvider.dart';
import '../Provider/client_signup.dart';
import '../Utils/colors.dart';
import 'book_list.dart';

class BookListPopup extends StatefulWidget {
  final TextEditingController vendorController;
  final TextEditingController editionController;
  final TextEditingController qtyController;
  final TextEditingController priceController;
  final ValueNotifier<double> totalNotifier;
  final Map<String, dynamic> gotocart;
  final String bookId;
  final VoidCallback onConfirm;

   BookListPopup({
    Key? key,
    required this.vendorController,
    required this.editionController,
    required this.qtyController,
    required this.priceController,
    required this.totalNotifier,
    required this.onConfirm,
    required this.bookId,
    required id, required category, required List subject, required this.gotocart,
  }) : super(key: key);

  @override
  State<BookListPopup> createState() => _BookListPopupState();
}

class _BookListPopupState extends State<BookListPopup> {
  List<String> selectedClasses = [];

  String selectedCategory = 'Client';
  String? selectedItem;

  var category;
  final List<CartBookModel> confirmedBooks = [];

  Map<String, dynamic> getConfirmedBooksMap() {
    Map<String, dynamic> allBooksMap = {};
    for (var book in confirmedBooks) {
      allBooksMap[book.bookId] = {
        'vendorId': book.vendorId,
        'quantity': book.quantity,
        'pricePerUnit': book.pricePerUnit,
        'total': book.total,
        'classes': book.classes.join(', ')
      };
    }
    return allBooksMap;
  }
  Map<String, dynamic> selectedBook = {};

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final bookProvider = Provider.of<BookProvider>(context, listen: false);
      await bookProvider.fetchBooks();

      _setupBookDetails(bookProvider);


      Provider.of<VendorProvider>(context, listen: false).fetchVendorList();
      Provider.of<ClientSignUpProvider>(context, listen: false).fetchClientNames();
    });
  }

  void _setupBookDetails(BookProvider bookProvider) {
    final book = bookProvider.getBookById(widget.bookId);

    if (book.isNotEmpty) {
      setState(() {
        selectedBook = book;
      });


      final price = book['price'];
      if (price != null) {
        widget.priceController.text = price.toString();
        calculateTotal();
      }


      final classString = book['class'];
      if (classString != null && classString is String) {
        selectedClasses = classString
            .split(',')
            .map((e) => e.trim())
            .where((e) => e.isNotEmpty)
            .toList();
      }
    }
  }


  // @override
  // void initState() {
  //   super.initState();
  //
  //   WidgetsBinding.instance.addPostFrameCallback((_) async {
  //     final bookProvider = Provider.of<BookProvider>(context, listen: false);
  //     await bookProvider.fetchBooks();
  //
  //     final fetchedBook = bookProvider.bookList.firstWhere(
  //           (book) => book['id'] == widget.bookId,
  //       orElse: () => {},
  //     );
  //
  //     if (fetchedBook.isNotEmpty) {
  //       setState(() {
  //         selectedBook = fetchedBook;
  //       });
  //
  //       final price = fetchedBook['price'];
  //       if (price != null) {
  //         widget.priceController.text = price.toString();
  //         calculateTotal();
  //       }
  //
  //       final classString = fetchedBook['class'];
  //       if (classString != null && classString is String) {
  //         selectedClasses = classString
  //             .split(',')
  //             .map((e) => e.trim())
  //             .where((e) => e.isNotEmpty)
  //             .toList();
  //       }
  //     }
  //
  //     Provider.of<VendorProvider>(context, listen: false).fetchVendorList();
  //     Provider.of<ClientSignUpProvider>(context, listen: false).fetchClientNames();
  //   });
  // }



  void calculateTotal() {
    double qty = double.tryParse(widget.qtyController.text) ?? 0;
    double price = double.tryParse(widget.priceController.text) ?? 0;
    widget.totalNotifier.value = qty * price;
  }

  List<dynamic> bookListing = [];
  List<dynamic> filteredBooks = [];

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
  Widget build(BuildContext context) {
    Map<int, Map<String, dynamic>> confirmList = {};
    int confirmIndex = 0;

    List<dynamic> bookListing = [];


    Map<int, Map<String, dynamic>> globalConfirmData = {};

    final appColor = AppColor();

    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(5),
      ),
      content: SizedBox(
        width: MediaQuery.of(context).size.width * 0.9,
        height: MediaQuery.of(context).size.height * 0.5,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownSearch<String>(
                items: ['Vendor', 'Client'],
                selectedItem: selectedCategory,
                onChanged: (value) {
                  setState(() {
                    selectedCategory = value!;
                    selectedItem = null;
                  });
                },
              ),
              const SizedBox(height: 10),
              Consumer<ClientSignUpProvider>(
                builder: (context, clientProvider, __) {
                  return Consumer<VendorProvider>(
                    builder: (context, vendorProvider, __) {
                      if (clientProvider.clientLoading ||
                          vendorProvider.vendorLoading) {
                        return const Center(
                          child: SpinKitFadingCircle(
                              color: Colors.black, size: 50.0),
                        );
                      }

                      List<String> dropdownItems = selectedCategory == 'Client'
                          ? clientProvider.clientList
                              .map((item) => item["name"] ?? "")
                              .toList()
                          : vendorProvider.vendorsList
                              .map((item) => item["name"] ?? "")
                              .toList();

                      return DropdownSearch<String>(
                        items: dropdownItems,
                        selectedItem: selectedItem ??
                            (dropdownItems.isNotEmpty
                                ? dropdownItems.first
                                : null),
                        popupProps: PopupProps.menu(
                          showSearchBox: true,
                          searchFieldProps: TextFieldProps(
                            decoration: const InputDecoration(
                              labelText: "Search...",
                              border: OutlineInputBorder(),
                            ),
                          ),
                          fit: FlexFit.tight,
                        ),
                        onChanged: (String? value) {
                          if (value != null) {
                            setState(() {
                              selectedItem = value;
                            });

                            if (selectedCategory == 'Client') {
                              String? selectedClientId =
                                  clientProvider.clientList.firstWhere(
                                      (client) => client['name'] == value,
                                      orElse: () => {})['id'];
                              clientProvider.setclientId(selectedClientId);
                            } else {
                              String? selectedVendorId =
                                  vendorProvider.vendorsList.firstWhere(
                                      (vendor) => vendor['name'] == value,
                                      orElse: () => {})['id'];
                              vendorProvider.setvendorId(selectedVendorId);
                            }
                          }
                        },
                      );
                    },
                  );
                },
              ),
              const SizedBox(height: 8),
              Consumer<BookProvider>(
                builder: (context, bookProvider, __) {
                  if (bookProvider.isLoading) {
                    return const Center(
                      child: SpinKitFadingCircle(color: Colors.black, size: 50.0),
                    );
                  }

                  String subjectId = bookProvider.selectedSubjectId ?? '';
                  List<String> classDropdownItems =
                      bookProvider.subjectClassMap[subjectId] ?? [];

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 8),


                      DropdownSearch<String>.multiSelection(
                        items: classDropdownItems,
                        selectedItems: selectedClasses,
                        onChanged: (List<String> selected) {
                          setState(() {
                            selectedClasses = List.from(selected);
                          });
                        },
                        popupProps: PopupPropsMultiSelection.menu(
                          showSearchBox: true,
                          showSelectedItems: true,
                          fit: FlexFit.loose,
                          itemBuilder: (context, item, isSelected) {
                            return StatefulBuilder(
                              builder: (context, localSetState) {
                                return CheckboxListTile(
                                  title: Text(item),
                                  value: selectedClasses.contains(item),
                                  controlAffinity: ListTileControlAffinity.leading,
                                  onChanged: (checked) {
                                    setState(() {
                                      if (checked == true) {
                                        selectedClasses.add(item);
                                      } else {
                                        selectedClasses.remove(item);
                                      }
                                    });
                                    localSetState(() {});
                                  },
                                );
                              },
                            );
                          },
                        ),
                        // dropdownBuilder: (context, selectedItems) {
                        //   return Wrap(
                        //     spacing: 6,
                        //     runSpacing: 6,
                        //     children: selectedItems.map((item) {
                        //       return Chip(
                        //         label: Text(item),
                        //         deleteIcon: const Icon(Icons.close),
                        //         onDeleted: () {
                        //           setState(() {
                        //             selectedClasses.remove(item);
                        //           });
                        //         },
                        //       );
                        //     }).toList(),
                        //   );
                        // },
                        dropdownDecoratorProps: const DropDownDecoratorProps(
                          dropdownSearchDecoration: InputDecoration(
                            labelText: "Select Class",
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),



                      const SizedBox(height: 20),
                    ],
                  );
                },
              ),




              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                      child: buildNumberField('QTY', widget.qtyController)),
                  const SizedBox(width: 8),
                  Expanded(
                      child: buildNumberField(
                          'PRICE/UNIT', widget.priceController)),
                ],
              ),
              const SizedBox(height: 8),
              buildTotalDisplay(),
            ],
          ),
        ),
      ),
      actions: [
        Align(
          alignment: Alignment.bottomCenter,
          child:
          Container(
            width: double.infinity,
            color: appColor.textColor,
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: TextButton(
              onPressed: () async {
                double quantity = double.tryParse(widget.qtyController.text.trim()) ?? 0;
                double price = double.tryParse(widget.priceController.text.trim()) ?? 0;
                double totalPrice = quantity * price;

                final String vendorId =
                    Provider.of<VendorProvider>(context, listen: false).getvendorId;

                final bookProvider = Provider.of<BookProvider>(context, listen: false);
                Map<String, dynamic> selectedBook = bookProvider.getBookById(widget.bookId);
                print("Quantity: $quantity, Price: $price, Total Price: $totalPrice");
                widget.gotocart.addAll({
                  'bookId': widget.bookId,
                  'vendor_id': vendorId,
                  'qty': quantity.toString(),
                  'price': price.toString(),
                  'total_price': totalPrice.toString(),
                  'class': selectedClasses.join(','),
                  'category': selectedBook['category'] ?? '',
                  'sub_category': selectedBook['sub_category'] ?? '',
                  'subject': selectedBook['subject'] ?? '',
                });

                print("GoToCart Data: ${widget.gotocart}");
                final cartProvider = Provider.of<CartProvider>(context, listen: false);

                cartProvider.addConfirmedBookItem(
                  CartBookModel(
                    bookId: widget.bookId,
                    vendorId: vendorId,
                    quantity: quantity,
                    pricePerUnit: price,
                    total: totalPrice,
                    classes: List<String>.from(selectedClasses),
                  ),
                );

                print("Book: ${cartProvider.getConfirmedBooksMap()}");


                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => BookListPage()),
                );
              },



              child: const Text(
                'CONFIRM',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),





        )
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
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
class CartBookModel {
  final String bookId;
  final String vendorId;
  final double quantity;
  final double pricePerUnit;
  final double total;
  final List<String> classes;

  CartBookModel({
    required this.bookId,
    required this.vendorId,
    required this.quantity,
    required this.pricePerUnit,
    required this.total,
    required this.classes,
  });
}
