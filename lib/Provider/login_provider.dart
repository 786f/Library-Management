import 'package:flutter/material.dart';

class LoginProvider extends ChangeNotifier {
  TextEditingController _usernameController = TextEditingController();
  TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;

  TextEditingController get usernameController => _usernameController;
  TextEditingController get passwordController => _passwordController;
  bool get obscurePassword => _obscurePassword;

  void togglePasswordVisibility() {
    _obscurePassword = !_obscurePassword;
    notifyListeners(); // Notify listeners when password visibility changes
  }

  void setUsername(String username) {
    _usernameController.text = username;
    notifyListeners(); // Notify listeners when the username changes
  }

  void setPassword(String password) {
    _passwordController.text = password;
    notifyListeners(); // Notify listeners when the password changes
  }
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  void setLoading(bool value){
    _isLoading=value;
    notifyListeners();
  }
  void getIslogin(){

  }
}
