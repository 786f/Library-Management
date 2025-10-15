import 'package:flutter/material.dart';
import 'package:library_management_system/Api/local.dart';
import 'package:library_management_system/Screens/User%20Registration/login_screen.dart';
import 'package:library_management_system/Screens/dashboard.dart';
import 'package:library_management_system/Screens/dashboard_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToNextScreen();
  }

  void _navigateToNextScreen() async {
    if(await Local.GetlocalStorageData()){
      Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
              builder: (context) => Dashboard()),
              (Route<dynamic> route) => false
      );
    }else{
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => LoginScreen(),
        ),
      );
    }
    await Future.delayed(const Duration(seconds: 1));

  }

  @override
  Widget build(BuildContext context) {


    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
        ),
        child: Center(
          child: Image.asset('assets/Luna1.png'),
          /*child: Text(
            'Welcome',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),*/
        ),
      ),
    );
  }
}
