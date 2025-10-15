import 'package:flutter/material.dart';
import 'package:library_management_system/Provider/employee_signup.dart';
import 'package:library_management_system/Screens/User%20Registration/initial_screen.dart';
import 'package:library_management_system/Utils/colors.dart';
import 'package:provider/provider.dart';

import '../../Api/Api.dart';
import '../../Loader.dart';
import '../../Provider/client_signup.dart';
import '../../sidebar.dart';

class EmployeeSignUp extends StatefulWidget {


  const EmployeeSignUp({super.key});

  @override
  State<EmployeeSignUp> createState() => _EmployeeSignUpState();
}

class _EmployeeSignUpState extends State<EmployeeSignUp> {

  TextEditingController name=TextEditingController();
  TextEditingController email=TextEditingController();
  TextEditingController address=TextEditingController();
  TextEditingController phonenumber=TextEditingController();
  TextEditingController aadhar=TextEditingController();
  TextEditingController pan=TextEditingController();
  TextEditingController password=TextEditingController();
  TextEditingController confirm=TextEditingController();
  void dispose() {
    name.dispose();
    email.dispose();
    address.dispose();
    phonenumber.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {



    final appColor = AppColor();
    final formKey = GlobalKey<FormState>();

    return Scaffold(
      drawer: const Sidebar(),
        appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
    child: AppBar(
    title: Text('Add Employee', style: TextStyle(fontSize: 25, color: Colors.white, fontWeight: FontWeight.bold, ),),


    backgroundColor: Color(0xFF5b6bf5),

    elevation: 5,
    shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(bottom: Radius.circular(10)),
    ),
    centerTitle: true,
    iconTheme: const IconThemeData(color: Colors.white),
    ),
    ),
      body: ChangeNotifierProvider(
      create: (_) => SignUpProvider(),
      child: Consumer<SignUpProvider>(
        builder: (context, signUpProvider, child) {
          return Scaffold(
            body: Container(
              decoration: BoxDecoration(
                color: appColor.backgroundColor,
              ),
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
                        child: Form(
                          key: formKey, // Assign GlobalKey to Form
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                "Information Detail",
                                style: TextStyle(
                                  fontSize: 36,
                                  fontWeight: FontWeight.bold,
                                  color: appColor.textColor,
                                ),
                              ),
                              const SizedBox(height: 20),
                              Text(
                                "Fill in the details to create your account",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 18,
                                  color: appColor.normalTextColor,
                                ),
                              ),
                              const SizedBox(height: 20),
                              _buildTextField(
                                controller: name,
                               // signUpProvider.getUserNameController,
                                hintText: "User Name",
                                icon: Icons.person,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "User Name is required";
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 15),
                              _buildTextField(
                                controller: email,
                                hintText: "E-Mail Id",
                                icon: Icons.email,
                                keyboardType: TextInputType.emailAddress,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "E-Mail is required";
                                  }
                                  if (!RegExp(
                                      r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$")
                                      .hasMatch(value)) {
                                    return "Enter a valid email";
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 15),
                              _buildTextField(
                                controller: phonenumber,
                                hintText: "Phone Number",
                                icon: Icons.phone,
                                keyboardType: TextInputType.phone,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "Phone Number is required";
                                  }
                                  if (value.length != 10 ||
                                      !RegExp(r'^\d+$').hasMatch(value)) {
                                    return "Enter a valid 10-digit phone number";
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 15),
                              _buildTextField(
                                controller: address,
                                hintText: "Address",
                                icon: Icons.location_on,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "Address is required";
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 15),
                              _buildTextField(
                                controller:aadhar ,
                                hintText: "Adhaar Card",
                                icon: Icons.assignment_ind,
                                keyboardType: TextInputType.number,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "Adhaar Card is required";
                                  }
                                  if (value.length != 12 ||
                                      !RegExp(r'^\d+$').hasMatch(value)) {
                                    return "Enter a valid 12-digit Adhaar number";
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 15),
                              _buildTextField(
                                controller: pan,
                                hintText: "Pan Card",
                                icon: Icons.card_membership,
                                validator: (value) {
                                  // if (value == null || value.isEmpty) {
                                  //   return "Pan Card is required";
                                  // }
                                  // if (!RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]{1}$')
                                  //     .hasMatch(value)) {
                                  //   return "Enter a valid Pan Card number";
                                  // }
                                  return null;
                                },
                              ),


                              const SizedBox(height: 15),
                              _buildPasswordTextField(
                                controller:password,
                                //signUpProvider.getPasswordController,
                                hintText: "Password",
                                icon: Icons.lock,
                                obscureText: signUpProvider.obscurePassword,
                                onPressed:
                                signUpProvider.togglePasswordVisibility,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "Password is required";
                                  }
                                  if (value.length < 6) {
                                    return "Password must be at least 6 characters long";
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 15),
                              _buildPasswordTextField(
                                controller: confirm,
                                //signUpProvider.getConfirmPasswordController,
                                hintText: "Confirm Password",
                                icon: Icons.lock,
                                obscureText:
                                signUpProvider.obscureConfirmPassword,
                                onPressed: signUpProvider
                                    .toggleConfirmPasswordVisibility,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "Confirm Password is required";
                                  }
                                  if (value !=
                                      signUpProvider
                                          .getPasswordController.text) {
                                    return "Passwords do not match";
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 30),
                              Consumer<ClientSignUpProvider>(
                                  builder: (cntx,pri,__) {
                                    return
                                      pri.isLoading?
                                      Loader(color:Colors.black,
                                        size: 44,):
                                      ElevatedButton(
                                        onPressed: () async{
                                          pri.setLoading(true);
                                          Map<String,dynamic>AddEmployee={
                                            'name':name.text,
                                            'email':email.text,
                                            'address':address.text,
                                            'phone_number':phonenumber.text,
                                            'password': password.text,
                                            'c_password': confirm.text,
                                            'aadhaar_number': aadhar.text,
                                            'pan_card_number': pan.text,
                                          };
                                          Api.AddEmployee(AddEmployee,context);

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
                                          "Add Employee",
                                          style: TextStyle(fontSize: 18, color: Colors.white),
                                        ),
                                      );
                                  }
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    required IconData icon,
    required String? Function(String?) validator,
    bool obscureText = false,
    TextInputType keyboardType = TextInputType.text,
  }) {
    final appColor = AppColor();
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      style:  TextStyle(color: appColor.textColor),
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: appColor.client_btn_color),
        hintText: hintText,
        hintStyle: TextStyle(color: appColor.client_btn_color),
        filled: true,
        fillColor: Colors.white.withOpacity(0.1),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: BorderSide(color: appColor.client_btn_color.withOpacity(0.5)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide:  BorderSide(color: appColor.client_btn_color),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: const BorderSide(color: Colors.red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: const BorderSide(color: Colors.red),
        ),
      ),
      validator: validator,
    );
  }

  Widget _buildPasswordTextField({

    required TextEditingController controller,
    required String hintText,
    required IconData icon,
    required bool obscureText,
    required VoidCallback onPressed,
    required String? Function(String?) validator,
  }) {
    final appColor = AppColor();
    return TextFormField(

      controller: controller,
      obscureText: obscureText,
      style: TextStyle(color: appColor.client_btn_color),
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: appColor.client_btn_color),
        hintText: hintText,
        hintStyle: TextStyle(color: appColor.client_btn_color),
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
        suffixIcon: IconButton(
          icon: Icon(
            obscureText ? Icons.visibility : Icons.visibility_off,
            color: Colors.white,
          ),
          onPressed: onPressed,
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: const BorderSide(color: Colors.red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: const BorderSide(color: Colors.red),
        ),
      ),
      validator: validator,
    );
  }
}
