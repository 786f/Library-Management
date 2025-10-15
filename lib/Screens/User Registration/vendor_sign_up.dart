import 'package:flutter/material.dart';
import 'package:library_management_system/Loader.dart';
import 'package:library_management_system/Provider/client_signup.dart';
import 'package:library_management_system/Screens/User%20Registration/initial_screen.dart';
import 'package:library_management_system/Utils/colors.dart';
import 'package:provider/provider.dart';

import '../../Api/Api.dart';


class VendorSignUp extends StatelessWidget {
  const VendorSignUp(void fetchVendor, {super.key});

  @override
  Widget build(BuildContext context) {
    final appColor = AppColor();
    final signUpProvider = Provider.of<ClientSignUpProvider>(context);

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: AppBar(
          title: Text('Add Vendor', style: TextStyle(fontSize: 25, color: Colors.white, fontWeight: FontWeight.bold, ),),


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
        decoration: BoxDecoration(
          color: appColor.backgroundColor,
        ),
        child: Center(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: Padding(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        "Add Vendor",
                        style: TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          color: appColor.textColor,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        "Fill in the details to create Vendor account",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18,
                          color: appColor.normalTextColor,
                        ),
                      ),
                      const SizedBox(height: 20),
                      _buildTextField(
                        controller: signUpProvider.userNameController,
                        hintText: "User Name",
                        icon: Icons.person,
                        isError: signUpProvider.isUserNameEmpty,
                      ),
                      const SizedBox(height: 15),
                      _buildTextField(
                        controller: signUpProvider.emailController,
                        hintText: "E-mail Id",
                        icon: Icons.email,
                        isError: signUpProvider.isEmailEmpty,
                        errorMessage: signUpProvider.isEmailInvalid
                            ? 'Invalid email format'
                            : null,
                      ),
                      const SizedBox(height: 15),
                      _buildTextField(
                        controller: signUpProvider.addressController,
                        hintText: "Address",
                        icon: Icons.location_on,
                        isError: signUpProvider.isAddressEmpty,
                      ),
                      const SizedBox(height: 15),
                      _buildTextField(
                        controller: signUpProvider.phoneController,
                        hintText: "Phone Number",
                        icon: Icons.phone,
                        keyboardType: TextInputType.phone,
                        isError: signUpProvider.isPhoneEmpty,
                      ),
                      const SizedBox(height: 15),
                      const SizedBox(height: 15),
                      const SizedBox(height: 30),
                      signUpProvider.isLoading?
                          Loader(color: Colors.black,size: 44,):
                      ElevatedButton(
                        onPressed: () async{
                          // signUpProvider.setLoading(true);
                          // Navigator.push(context, MaterialPageRoute(builder: (context)=>Dashboard()));
                          // Validate fields
                          // if (!signUpProvider.validateForm()) {
                            Map<String,dynamic>AddVendorData={
                              'name':signUpProvider.userNameController.text,
                              'email':signUpProvider.emailController.text,
                              'address':signUpProvider.addressController.text,
                              'p_number':signUpProvider.phoneController.text,
                            };


                           Api.AddVendor(AddVendorData,context);
                            // print(AddVendorData);
                            // Show Snackbar for missing fields
                            // String errorMessage = '';
                            //
                            // if (signUpProvider.isUserNameEmpty) {
                            //   errorMessage = 'User Name is required';
                            // } else if (signUpProvider.isEmailEmpty &&
                            //     signUpProvider.isPhoneEmpty) {
                            //   errorMessage =
                            //   'You must fill either email or phone number';
                            // } else if (signUpProvider.isAddressEmpty) {
                            //   errorMessage = 'Address is required';
                            // } else if (signUpProvider.isPhoneEmpty &&
                            //     signUpProvider.isEmailEmpty) {
                            //   errorMessage = 'Please fill in phone or email';
                            // }
                            //
                            // if (errorMessage.isNotEmpty) {
                            //   ScaffoldMessenger.of(context).showSnackBar(
                            //     SnackBar(
                            //       content: Text(errorMessage),
                            //       backgroundColor: Colors.red,
                            //     ),
                            //   );
                            // }
                          // } else {
                          //   // Proceed if validation passes
                          //
                          // }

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
                          "Add Vendor",
                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    required IconData icon,
    bool obscureText = false,
    TextInputType keyboardType = TextInputType.text,
    bool isError = false,
    String? errorMessage,
  }) {
    final appColor = AppColor();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: controller,
          obscureText: obscureText,
          keyboardType: keyboardType,
          style: TextStyle(color: appColor.textColor),
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: appColor.client_btn_color),
            hintText: hintText,
            hintStyle:  TextStyle(color: appColor.client_btn_color),
            filled: true,
            fillColor: Colors.white.withOpacity(0.1),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(5),
              borderSide: BorderSide(
                color: isError ? appColor.client_btn_color : appColor.client_btn_color.withOpacity(0.5),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(5),
              borderSide: BorderSide(color: appColor.client_btn_color),
            ),
          ),
        ),
        if (errorMessage != null)
          Padding(
            padding: const EdgeInsets.only(top: 5),
            child: Text(
              errorMessage,
              style: TextStyle(color: Colors.red, fontSize: 12),
            ),
          ),
      ],
    );
  }
}
