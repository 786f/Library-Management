import 'package:flutter/material.dart';
import 'package:library_management_system/Screens/User%20Registration/client_sign_up.dart';
import 'package:library_management_system/Screens/User%20Registration/employee_sign_up.dart';
import 'package:library_management_system/Screens/User%20Registration/vendor_sign_up.dart';
import 'package:library_management_system/Screens/addbook.dart';
import 'package:library_management_system/Screens/buy.dart';
import 'package:library_management_system/Screens/transition.dart';
import 'package:library_management_system/Screens/vendorlisting.dart';
import 'package:library_management_system/Utils/colors.dart';
import 'package:library_management_system/Widgets/book_listing.dart';
import 'package:library_management_system/sidebar.dart';

import '../Widgets/book_list.dart';
import 'clientlisting.dart';
import 'employeelist.dart';

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const Sidebar(),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: AppBar(
          title: const Text(
            "Dashboard",
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Color(0xFF5b6bf5),

          elevation: 5,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(10)),
          ),
          centerTitle: true,
          iconTheme: const IconThemeData(color: Colors.white),
        ),
      ),
      body: Container(
        margin: EdgeInsets.only(top: 20),
        padding: const EdgeInsets.all(5),
        child: Column(
          children: [
            SizedBox(height: 10),
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  //mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CardWidget(
                      page: 'Books',
                      image: 'assets/AddBook.png',
                      color: Color(0xff6673ed),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) =>/*Buy()*/BookListPage()),
                        );
                      },
                    ),
                    CardWidget(
                      page: 'Transaction',
                      image: 'assets/Transition.png',
                      color: Color(0xFF5b6bf5),
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context)=>Transition())
                        );
                      },
                    ),
                  ],
                ),
                SizedBox(height: 10),

                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    //mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CardWidget(
                          page: 'Vendor',
                          image: 'assets/AddVendor.png',
                          color: Color(0xFF5b6bf5),
                          onPressed: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) =>
                                    VendorListing())
                            );
                          }
                      ),
                      CardWidget(
                          page: 'Client',
                          image: 'assets/AddClient.png',
                          color: Color(0xFF5b6bf5),
                          onPressed: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) =>
                                    ClientListing())
                            );
                          }
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CardWidget(
                        page: 'Employee',
                        image: 'assets/AddEmployee.png',
                        color: Color(0xFF5b6bf5),
                        onPressed: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) =>
                                  EmployeeList())
                          );
                        }
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
class CardWidget extends StatelessWidget {
  final String page;
  final String image;
  final Color color;
  final VoidCallback onPressed;

  const CardWidget({
    required this.page,
    required this.image,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Card(
        color: color,
        elevation: 5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        child: Container(
          height: 150,
          width: 150,
          alignment: Alignment.center,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                image,
                height: 80,
              ),
              Text(
                page,
                style: TextStyle(fontSize: 20, color: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}









