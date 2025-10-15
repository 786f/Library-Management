import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:library_management_system/Api/Api.dart';
import 'package:library_management_system/Screens/User%20Registration/initial_screen.dart';
import 'package:library_management_system/Screens/dashboard.dart';
import 'package:library_management_system/Utils/colors.dart'; // Import the AppColor class
import 'package:provider/provider.dart';
import 'package:library_management_system/Provider/login_provider.dart'; // Import the provider class

class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool passwordVisible = true;
  TextEditingController userName=TextEditingController();
  TextEditingController pass=TextEditingController();
  @override
  Widget build(BuildContext context) {
    final appColor = AppColor(); // Initialize AppColor instance
    final loginProvider = Provider.of<LoginProvider>(context);
// print("dfd");
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          color: appColor
              .backgroundColor, // Use background color gradient from AppColor
        ),
        child: Center(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset('assets/Luna1.png'),
                        Text(
                          "Login",
                          style: TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                            color: appColor.textColor,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          "Enter your credentials to login",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 18,
                            color: appColor.normalTextColor,
                          ),
                        ),
                        const SizedBox(height: 20),
                        _buildTextField(
                          controller:userName,
                          hintText: "User Name",
                          icon: Icons.person,
                          // onChanged: (value) {
                          //   loginProvider.setUsername(value);
                          // },
                        ),
                        const SizedBox(height: 15),
                        _buildTextField(
                          controller:pass,
                          obscureText: passwordVisible,
                          hintText: "Password",
                          icon: Icons.lock,

                          suffixIcon: IconButton(
                            icon: Icon(
                              passwordVisible
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              color: Colors.grey,
                            ),
                            onPressed: () {
                              setState(() {
                                passwordVisible = !passwordVisible;
                              });
                            },
                          ),
                          // onChanged: (value) {
                          //   loginProvider.setPassword(value);
                          // },
                        ),
                        const SizedBox(height: 30),
                        Consumer<LoginProvider>(
                            builder: (cntx,pro,__){
                              return
                                pro.isLoading?
                                SpinKitFadingCircle(
                                  color: Colors.black,
                                  size: 90.0,
                                ):
                                ElevatedButton(
                                  onPressed: () async{
                                    loginProvider.setLoading(true);
                                    if(await Api.login(userName.text,pass.text,context)){
                                      Navigator.pushAndRemoveUntil(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) => Dashboard()),
                                              (Route<dynamic> route) => false
                                      );
                                    }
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
                                    "Login",
                                    style: TextStyle(fontSize: 18, color: Colors.white),
                                  ),
                                );
                            }
                        ),
                        // ElevatedButton(
                        //   onPressed: () async{
                        //     print('te');
                        //     print('te');
                        //      loginProvider.setLoading(true);
                        //      print(loginProvider.isLoading);
                        //     if(await Api.login(userName.text,pass.text,context)){
                        //       Navigator.pushAndRemoveUntil(
                        //           context,
                        //           MaterialPageRoute(
                        //               builder: (context) => Dashboard()),
                        //               (Route<dynamic> route) => false
                        //       );
                        //     }
                        //     // Validation for required fields
                        //     // if (loginProvider.usernameController.text.isEmpty) {
                        //     //   _showSnackbar(
                        //     //       context, "Please enter your user name.");
                        //     // } else if (loginProvider
                        //     //     .passwordController.text.isEmpty) {
                        //     //   _showSnackbar(
                        //     //       context, "Please enter your password.");
                        //     // } else if (loginProvider
                        //     //         .passwordController.text.length <
                        //     //     6) {
                        //     //   _showSnackbar(context,
                        //     //       "Password must be at least 6 characters long.");
                        //     // } else {
                        //     //   // Proceed to HomeScreen after validation passes
                        //     //   Navigator.push(
                        //     //     context,
                        //     //     MaterialPageRoute(
                        //     //         builder: (context) => InitialScreen()),
                        //     //   );
                        //     // }
                        //   },
                        //   style: ElevatedButton.styleFrom(
                        //     backgroundColor: appColor.client_btn_color,
                        //     padding: const EdgeInsets.symmetric(
                        //         horizontal: 80, vertical: 15),
                        //     shape: RoundedRectangleBorder(
                        //       borderRadius: BorderRadius.circular(12),
                        //     ),
                        //     elevation: 5,
                        //   ),
                        //
                        //   child: const Text(
                        //     "Login",
                        //     style: TextStyle(fontSize: 18, color: Colors.white),
                        //   ),
                        // ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  final appcolor = AppColor();

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    required IconData icon,
    bool obscureText = false,
    Widget? suffixIcon,
    // required ValueChanged<String> onChanged,
  }) {
    final appColor = AppColor();
    return TextField(
      controller: controller,
      obscureText: obscureText,
      style: TextStyle(color: appcolor.textColor),
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: appColor.client_btn_color),
        hintText: hintText,
        hintStyle: TextStyle(color: appColor.textColor),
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
        suffixIcon: suffixIcon,
      ),
      // onChanged: onChanged,
    );
  }

  void _showSnackbar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}