import 'package:flutter/material.dart';

import '../Api/Netwokr.dart';

class SignUpProvider with ChangeNotifier {
  // TextEditingControllers for the form fields
  final TextEditingController userNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController adhaarController = TextEditingController();
  final TextEditingController panController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  // Getters for the form field controllers
  TextEditingController get getUserNameController => userNameController;
  TextEditingController get getEmailController => emailController;
  TextEditingController get getPasswordController => passwordController;
  TextEditingController get getConfirmPasswordController =>
      confirmPasswordController;
  TextEditingController get getAdhaarController => adhaarController;
  TextEditingController get getPanController => panController;
  TextEditingController get getAddressController => addressController;
  TextEditingController get getPhoneController => phoneController;

  bool get obscurePassword => _obscurePassword;
  bool get obscureConfirmPassword => _obscureConfirmPassword;

  void togglePasswordVisibility() {
    _obscurePassword = !_obscurePassword;
    notifyListeners();
  }

  void toggleConfirmPasswordVisibility() {
    _obscureConfirmPassword = !_obscureConfirmPassword;
    notifyListeners();
  }

  bool validateForm() {
    return userNameController.text.isNotEmpty &&
        emailController.text.isNotEmpty &&
        passwordController.text.isNotEmpty &&
        confirmPasswordController.text.isNotEmpty &&
        adhaarController.text.isNotEmpty &&
        panController.text.isNotEmpty &&
        addressController.text.isNotEmpty &&
        phoneController.text.isNotEmpty &&
        passwordController.text == confirmPasswordController.text;
  }


  // Future<List<String>> fetchEmployeeNames() async {
  //   _clientLoading = true;
  //   notifyListeners();
  //
  //   try {
  //     var resp = await Network.getRequest(endpoint: 'getEmployeeList');
  //
  //     if (resp != null && resp.containsKey('Clients')) {
  //       _clients = List<Map<String, String>>.from(
  //         resp['Clients'].map((client) => {
  //           'id': client['id'].toString(),
  //           'name': client['name'].toString(),
  //         }),
  //       );
  //
  //       print("Processed Clients List: $_clients");
  //
  //       _clientLoading = false;
  //       notifyListeners();
  //
  //
  //       return _clients.map((client) => client['name']!).toList();
  //     } else {
  //       _clients = [];
  //       _clientLoading = false;
  //       notifyListeners();
  //       return [];
  //     }
  //   } catch (e) {
  //     print("Error fetching clients: $e");
  //     _clients = [];
  //     _clientLoading = false;
  //     notifyListeners();
  //     return [];
  //   }
  // }

}
