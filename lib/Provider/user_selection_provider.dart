import 'package:flutter/material.dart';

class UserSelectionProvider with ChangeNotifier {
  String? _selectedUserName;
  String _searchQuery = '';

  // Getter for selected user name
  String? get selectedUserName => _selectedUserName;

  // Getter for search query
  String get searchQuery => _searchQuery;

  // Method to update the selected username
  void updateUserSelection(String? newUserName) {
    _selectedUserName = newUserName;
    notifyListeners();
  }

  // Method to update the search query
  void updateSearchQuery(String newQuery) {
    _searchQuery = newQuery;
    notifyListeners();
  }

  // Method to clear the selected user
  void clearSelectedUser() {
    _selectedUserName = null;
    notifyListeners();
  }

  // Method to get filtered clients based on search query
  List<String> getFilteredClients(List<String> allClients) {
    return allClients
        .where((client) =>
            client.toLowerCase().contains(_searchQuery.toLowerCase()))
        .toList();
  }
}
