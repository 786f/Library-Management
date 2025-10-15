import 'package:flutter/material.dart';
import 'package:library_management_system/Screens/User%20Registration/login_screen.dart';
import 'package:library_management_system/Screens/User%20Registration/vendor_sign_up.dart';
import 'package:library_management_system/Screens/addbook.dart';
import 'package:library_management_system/Screens/addsubcategory.dart';
import 'package:library_management_system/Screens/bookadd.dart';
import 'package:library_management_system/Screens/category.dart';
import 'package:library_management_system/Screens/dashboard.dart';
import 'Screens/User Registration/client_sign_up.dart';
import 'Screens/User Registration/employee_sign_up.dart';
import 'Screens/buy.dart';
import 'Screens/clientlisting.dart';
import 'Screens/employeelist.dart';
import 'Screens/sell.dart';
import 'Screens/vendorlisting.dart';
import 'Widgets/book_list.dart';

class Sidebar extends StatelessWidget {
  const Sidebar({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(),
            child: Column(
              children: [
                Image.asset(
                  'assets/Luna1.png',
                  height: 130,
                  width: 120,
                  fit: BoxFit.cover,
                ),
              ],
            ),
          ),

          ListTile(
            leading: Image.asset('assets/home.png', color: Colors.black87, height: 30),
            title: const Text("Home"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Dashboard()),
              );
            },
          ),

          ListTile(
            leading: Image.asset(
              'assets/BuySell.png',
              color: Colors.black87,
              height: 30,
            ),
            title: const Text("Buy/Sell"),
            onTap: () {
              showDialog(
                context: context,
                builder: (BuildContext context) {
                  return AlertDialog(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),

                    title: const Text("Choose an Option"),
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ListTile(
                          title: const Text("Buy "),
                          onTap: () {
                            Navigator.pop(context);
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>  Buy(),
                              ),
                            );
                          },
                        ),
                        ListTile(
                          title: const Text("Sell "),
                          onTap: () {
                            Navigator.pop(context);
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>  Sell(),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),

          ListTile(
            leading: Image.asset('assets/AddBook.png', color: Colors.black87, height: 30),
            title: const Text("Book"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => BookListPage()),
              );
            },
          ),

          ListTile(
            leading: Image.asset('assets/AddClient.png', color: Colors.black87, height: 18),
            title: const Text("Client"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ClientListing()),
              );
            },
          ),

          ListTile(
            leading: Image.asset('assets/AddVendor.png', color: Colors.black87, height: 30),
            title: const Text("Vendor"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => VendorListing()),
              );
            },
          ),

          ListTile(
            leading: Image.asset('assets/AddEmployee.png', color: Colors.black87, height: 35),
            title: const Text("Employee"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => EmployeeList()),
              );
            },
          ),

          ListTile(
            leading: Image.asset('assets/category1.png', color: Colors.black87, height: 30),
            title: const Text("Add Publication"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Category()),
              );
            },
          ),


          const Divider(),

          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text("Logout"),
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
            },
          ),
        ],
      ),
    );
  }
}
