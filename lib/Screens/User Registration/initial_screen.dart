/*import 'package:flutter/material.dart';
import 'package:library_management_system/Provider/initial_screen_provider.dart';
import 'package:library_management_system/Screens/User%20Registration/client_sign_up.dart';
import 'package:library_management_system/Screens/User%20Registration/employee_sign_up.dart';
import 'package:library_management_system/Utils/colors.dart';
import 'package:library_management_system/Widgets/book_listing.dart';
import 'package:provider/provider.dart';

class InitialScreen extends StatelessWidget {
  const InitialScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final appcolor = AppColor();

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(

        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Welcome",
                style: TextStyle(
                  fontSize: size.width * 0.08,
                  fontWeight: FontWeight.bold,
                  color: appcolor.textColor,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "Choose your role to get started",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: size.width * 0.045,
                  color: appcolor.normalTextColor,
                ),
              ),
              const SizedBox(height: 40),
              _buildButton(
                context,
                title: "Sign Up as Client",
                color: appcolor.client_btn_color,
                onPressed: () {
                  // Set role as client and navigate
                  Provider.of<UserRoleProvider>(context, listen: false)
                      .setRole('Client');
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ClientSignUp()),
                  );
                },
              ),
              const SizedBox(height: 20),
              _buildButton(
                context,
                title: "Sign Up as Employee",
                color: appcolor.employee_btn_color,
                onPressed: () {
                  // Set role as employee and navigate
                  Provider.of<UserRoleProvider>(context, listen: false)
                      .setRole('Employee');
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => EmployeeSignUp()),
                  );
                },
              ),
              const SizedBox(height: 20),
              _buildButton(
                context,
                title: "Add Book",
                color: appcolor.employee_btn_color,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => BookListing()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildButton(BuildContext context,
      {required String title,
        required Color color,
        required VoidCallback onPressed}) {
    final size = MediaQuery.of(context).size;
    final appcolor = AppColor();
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(
          horizontal: size.width * 0.2,
          vertical: size.height * 0.02,
        ),
        backgroundColor: color,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        elevation: 5,
      ),
      child: Text(
        title,
        style:
        TextStyle(fontSize: size.width * 0.045, color: appcolor.textColor),
      ),
    );
  }
}
*/