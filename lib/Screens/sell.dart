import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:library_management_system/Provider/book_provider.dart';
import 'package:library_management_system/Screens/add_to_cart_screen.dart';
import 'package:library_management_system/Screens/sellgotocart.dart';
import 'package:library_management_system/Utils/colors.dart';
import 'package:provider/provider.dart';

import '../Api/Api.dart';
import '../Loader.dart';
import '../Provider/VendorProvider.dart';
import '../Widgets/SellPopup.dart';
import '../sidebar.dart';
import 'gotocartscreen.dart';

class Sell extends StatefulWidget {
   Sell ({super.key});

  @override
  State<Sell> createState() => _SellState();
}

class _SellState extends State<Sell> {
  final TextEditingController searchController = TextEditingController();
  final TextEditingController qtyController = TextEditingController();

  final TextEditingController pieceController = TextEditingController();

  final ValueNotifier<double> totalNotifier = ValueNotifier(0.0);

  List<dynamic> bookListing = [];
  List<dynamic> filteredBooks = [];
  List<dynamic> filteredVendors=[];


  void calculateTotal() {
    final qty = double.tryParse(qtyController.text) ?? 0;
    final piece = double.tryParse(pieceController.text) ?? 0;

    totalNotifier.value = qty * piece;
  }

  // void fetchVendor() async {
  //   var response = await Provider.of<VendorProvider>(context, listen: false).fetchVendorList();
  //   if (response != null) {
  //     setState(() {
  //       bookListing = response;
  //       filteredBooks = response;
  //     });
  //   }
  // }

  void fetchBooks() async {
    var response = await Api.BookListing();
    if (response != null) {
      setState(() {
        bookListing = response;
        filteredBooks = response;
        //filteredVendors = response;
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
    Provider.of<VendorProvider>(context, listen: false).fetchVendorList();
   // fetchVendor();
    searchController.addListener(() {
      _filterBooks(searchController.text);
    });
  }


  @override
   Widget build(BuildContext context) {
     final appColor = AppColor();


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
                        // itemCount: bookListing.length,
                         itemBuilder: (context, index) {
                           final book = filteredBooks[index];
                           //final vendor = filteredVendors[index];
                          final vendor = filteredBooks[index];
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
                                 //
                                 //   ),
                                 //   child: CachedNetworkImage(
                                 //       imageUrl: book['images'],
                                 //       placeholder: (context, url) =>Image.asset('assets/book-cover-placeholder.png'),
                                 //       errorWidget:
                                 //           (context, url, error) =>
                                 //           Icon(Icons.error),
                                 //       fit: BoxFit.cover
                                 //
                                 //   ),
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
                                         //
                                         // Text(
                                         //   'Author: ${book['author_name']}',
                                         //   style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
                                         // ),
                                         //
                                         //
                                         //
                                         // Text('Genre: ${book['category']}', style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
                                         // Text('Edition: ${book['bookedition']}', style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
                                         //
                                         // Text('ISBN: ${book['isbn'].toString()}', style:  TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
                                         //

                                       ],
                                     ),
                                   ),
                                 ),
                                 TextButton(

                                   onPressed: () {
                                     showPopup(context,book["id"], vendor["id"]);
                                     },
                                   child: Padding(
                                     padding: const EdgeInsets.all(10),
                                     child: Icon(Icons.add_circle_rounded, size: 25,),
                                     // child: Image.asset(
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
                   if (filteredBooks.isNotEmpty) {
                     Navigator.push(
                       context,
                       MaterialPageRoute(
                         builder: (context) => SellGoToCart(
                           id: filteredBooks[0]["id"],
                           bookId: filteredBooks[0]["id"],

                           qty: '',
                           //piece: '',
                          //price: filteredBooks[0] ,
                           piece: "",
                          // qty: filteredBooks[0][""]
                         ),
                       ),
                     );
                   }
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
}
void showPopup(BuildContext context, bookId, id, ) => showDialog(
  context: context,
  builder: (context) => SellPopup(
    id: id,
    bookId: bookId,
    qtyController: TextEditingController(),
    pieceController: TextEditingController(),
    totalNotifier: ValueNotifier<double>(0.0),
    onConfirm: () {},
  ),
);