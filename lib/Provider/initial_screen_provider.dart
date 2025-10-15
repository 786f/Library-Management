import 'package:flutter/material.dart';

class UserRoleProvider extends ChangeNotifier {
  String _selectedRole = ''; // Store the role

  String get selectedRole => _selectedRole;

  void setRole(String role) {
    _selectedRole = role;
    notifyListeners(); // Notify listeners about the change
  }
}
