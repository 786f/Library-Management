import 'package:flutter/material.dart';
import 'package:library_management_system/Provider/client_signup.dart';
import 'package:library_management_system/Screens/add_to_cart_screen.dart';
import 'package:library_management_system/Utils/colors.dart';
import 'package:provider/provider.dart';

class SignUpDialog extends StatelessWidget {
  const SignUpDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final appColor = AppColor();
    final signUpProvider = Provider.of<ClientSignUpProvider>(context);

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      backgroundColor: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: appColor.backgroundColor,
          borderRadius: BorderRadius.circular(15),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "Sign Up",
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
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  // Validate fields
                  if (!signUpProvider.validateForm()) {
                    // Show Snackbar for missing fields
                    String errorMessage = '';

                    if (signUpProvider.isUserNameEmpty) {
                      errorMessage = 'User Name is required';
                    } else if (signUpProvider.isEmailEmpty &&
                        signUpProvider.isPhoneEmpty) {
                      errorMessage =
                      'You must fill either email or phone number';
                    } else if (signUpProvider.isAddressEmpty) {
                      errorMessage = 'Address is required';
                    } else if (signUpProvider.isPhoneEmpty &&
                        signUpProvider.isEmailEmpty) {
                      errorMessage = 'Please fill in phone or email';
                    }

                    if (errorMessage.isNotEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(errorMessage),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                  } else {
                    // Proceed if validation passes
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => AddToCartScreen()),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: appColor.client_btn_color,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  elevation: 5,
                ),
                child: const Text(
                  "Sign Up",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ],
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: controller,
          obscureText: obscureText,
          keyboardType: keyboardType,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: Colors.white),
            hintText: hintText,
            hintStyle: const TextStyle(color: Colors.white70),
            filled: true,
            fillColor: Colors.white.withOpacity(0.1),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: BorderSide(
                color: isError ? Colors.red : Colors.white.withOpacity(0.5),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: const BorderSide(color: Colors.white),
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
