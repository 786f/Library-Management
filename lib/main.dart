import 'package:flutter/material.dart';
import 'package:library_management_system/Provider/VendorProvider.dart';
import 'package:library_management_system/Provider/book_provider.dart';
import 'package:library_management_system/Provider/client_signup.dart';
import 'package:library_management_system/Provider/employee_signup.dart';
import 'package:library_management_system/Provider/initial_screen_provider.dart';
import 'package:library_management_system/Provider/login_provider.dart';
import 'package:library_management_system/Provider/user_selection_provider.dart';
import 'package:library_management_system/Screens/User%20Registration/employee_sign_up.dart';
import 'package:library_management_system/Screens/User%20Registration/login_screen.dart';
import 'package:library_management_system/Screens/add_to_cart_screen.dart';
import 'package:library_management_system/Screens/dashboard_screen.dart';
import 'package:library_management_system/Screens/splashscreen.dart';
import 'package:library_management_system/Widgets/book_list.dart';
import 'package:library_management_system/Widgets/book_listing.dart';

import 'package:provider/provider.dart';

import 'Provider/cartProvider.dart';
import 'Provider/transaction_provider.dart';
import 'Screens/User Registration/client_sign_up.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ClientSignUpProvider()),
        ChangeNotifierProvider(create: (_) => SignUpProvider()),
        ChangeNotifierProvider(create: (_) => UserRoleProvider()),
        ChangeNotifierProvider(create: (_) => LoginProvider()),
        ChangeNotifierProvider(create: (_) => BookProvider()),
        ChangeNotifierProvider(create: (_) => UserSelectionProvider()),
        ChangeNotifierProvider(create: (_) => VendorProvider()),
        ChangeNotifierProvider(create: (_) => TransactionProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,

        //home: SplashScreen(),

        home: SplashScreen(),
      ),
    );
  }
}
