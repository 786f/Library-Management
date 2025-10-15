import 'package:flutter/material.dart';
import 'package:library_management_system/Loader.dart';
import 'package:library_management_system/Provider/client_signup.dart';
import 'package:library_management_system/Provider/employee_signup.dart';
import 'package:library_management_system/Screens/User%20Registration/initial_screen.dart';
import 'package:library_management_system/Utils/colors.dart';
import 'package:provider/provider.dart';
import '../../Api/Api.dart';
import '../../sidebar.dart';
class ClientSignUp extends StatefulWidget {
  const ClientSignUp({super.key});

  @override
  State<ClientSignUp> createState() => _ClientSignUpState();
}

class _ClientSignUpState extends State<ClientSignUp> {
  TextEditingController name=TextEditingController();
  TextEditingController email=TextEditingController();
  TextEditingController address=TextEditingController();
  TextEditingController phonenumber=TextEditingController();
  @override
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
    final signUpProvider = Provider.of<ClientSignUpProvider>(context);

    return Scaffold(

      drawer: const Sidebar(),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: AppBar(
          title: Text('Add Client', style: TextStyle(fontSize: 25, color: Colors.white, fontWeight: FontWeight.bold, ),),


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
                        "Add Client",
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
                        hintText: "User Name",
                        icon: Icons.person,
                        // isError: signUpProvider.isUserNameEmpty,
                      ),
                      const SizedBox(height: 15),
                      _buildTextField(
                        controller: email,
                        hintText: "E-mail Id",
                        icon: Icons.email,
                        // isError: signUpProvider.isEmailEmpty,
                        // errorMessage: signUpProvider.isEmailInvalid
                        //     ? 'Invalid email format'
                        //     : null,
                      ),
                      const SizedBox(height: 15),
                      _buildTextField(
                        controller: address,
                        hintText: "Address",
                        icon: Icons.location_on,
                        // isError: signUpProvider.isAddressEmpty,
                      ),
                      const SizedBox(height: 15),
                      _buildTextField(
                        controller:phonenumber,
                        hintText: "Phone Number",
                        icon: Icons.phone,
                        keyboardType: TextInputType.phone,
                        // isError: signUpProvider.isPhoneEmpty,
                      ),
                      const SizedBox(height: 15),
                      const SizedBox(height: 15),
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
                              Map<String,dynamic>AddClient={
                                'name':name.text,
                                'email':email.text,
                                'address':address.text,
                                'p_number':phonenumber.text,
                              };
                              Api.AddClient(AddClient,context);
                             // Navigator.push(context, MaterialPageRoute(builder: (context)=>Dashboard()));
                              // Validate fields
                              // if (!signUpProvider.validateForm()) {
                              //   // Show Snackbar for missing fields
                              //   String errorMessage = '';
                              //
                              //   if (signUpProvider.isUserNameEmpty) {
                              //     errorMessage = 'User Name is required';
                              //   } else if (signUpProvider.isEmailEmpty &&
                              //       signUpProvider.isPhoneEmpty) {
                              //     errorMessage =
                              //     'You must fill either email or phone number';
                              //   } else if (signUpProvider.isAddressEmpty) {
                              //     errorMessage = 'Address is required';
                              //   } else if (signUpProvider.isPhoneEmpty &&
                              //       signUpProvider.isEmailEmpty) {
                              //     errorMessage = 'Please fill in phone or email';
                              //   }
                              //
                              //   if (errorMessage.isNotEmpty) {
                              //     ScaffoldMessenger.of(context).showSnackBar(
                              //       SnackBar(
                              //         content: Text(errorMessage),
                              //         backgroundColor: Colors.red,
                              //       ),
                              //     );
                              //   }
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
                              "Add Client",
                              style: TextStyle(fontSize: 18, color: Colors.white),
                            ),
                          );
                        }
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
