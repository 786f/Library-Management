import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../Api/Netwokr.dart';

class ClientSignUpProvider with ChangeNotifier {
  // Form controllers
  TextEditingController userNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController phoneController = TextEditingController();

  // Password visibility states

  // Fields to track whether they are filled or not
  bool _isUserNameEmpty = false;
  bool _isEmailEmpty = false;
  bool _isPhoneEmpty = false;
  bool _isAddressEmpty = false;
  bool _isEmailInvalid = false;

  bool get isUserNameEmpty => _isUserNameEmpty;
  bool get isEmailEmpty => _isEmailEmpty;
  bool get isPhoneEmpty => _isPhoneEmpty;
  bool get isAddressEmpty => _isAddressEmpty;
  bool get isEmailInvalid => _isEmailInvalid;

  // Email validation regex
  bool _isValidEmail(String email) {
    final emailRegex =
        RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,4}$');
    return emailRegex.hasMatch(email);
  }

  // Form validation with checks for empty fields
  bool validateForm() {
    // Reset previous errors
    _isUserNameEmpty = userNameController.text.isEmpty;
    _isEmailEmpty = emailController.text.isEmpty;
    _isPhoneEmpty = phoneController.text.isEmpty;
    _isAddressEmpty = addressController.text.isEmpty;

    // Check for empty fields and set errors
    _isEmailInvalid = !_isEmailEmpty && !_isValidEmail(emailController.text);

    // Check for required fields
    if (_isUserNameEmpty || _isAddressEmpty) {
      notifyListeners();
      return false;
    }

    // Check that at least one of email or phone is filled
    if (_isEmailEmpty && _isPhoneEmpty) {
      notifyListeners();
      return false;
    }

    return true;
  }
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  void setLoading(bool value){
    _isLoading=value;
    notifyListeners();
  }

  // fetchClientNames() {
  //
  //
  // }


  bool _clientLoading = false;
  List<Map<String, String>> _clients = [];

  bool get clientLoading => _clientLoading;
  List<Map<String, String>> get clientList => _clients;
  bool _vendorLoading = false;
  List<Map<String, String>> _vendors = [];

  bool get vendorLoading => _vendorLoading;

  List<Map<String, String>> get vendorsList => _vendors;

  Future<List<String>> fetchClientNames() async {
    _clientLoading = true;
    notifyListeners();

    try {
      var resp = await Network.getRequest(endpoint: 'getClientList');

      if (resp != null && resp.containsKey('Clients')) {
        _clients = List<Map<String, String>>.from(
          resp['Clients'].map((client) => {
            'id': client['id'].toString(),
            'name': client['name'].toString(),
          }),
        );

        //print("Processed Clients List: $_clients");

        _clientLoading = false;
        notifyListeners();


        return _clients.map((client) => client['name']!).toList();
      } else {
        _clients = [];
        _clientLoading = false;
        notifyListeners();
        return [];
      }
    } catch (e) {
      print("Error fetching clients: $e");
      _clients = [];
      _clientLoading = false;
      notifyListeners();
      return [];
    }
  }

  Future<List<String>> clientlist() async {
    _clientLoading = true;
    notifyListeners();

    try {

      var resp = await Network.getRequest(endpoint: 'getClientList/1');

      if (resp != null && resp.containsKey('Clients')) {

        _clients = List<Map<String, String>>.from(

          resp['Clients'].map((client) => {
            'id': client['id'].toString(),
            'name': client['name'].toString(),
            'email': client['email'].toString(),
            'address': client['address'].toString(),
            'p_number': client['p_number'].toString(),
          }),
        );
        print(_clients);
        print(_clientId);
        //print("Processed Clients List: $_clients");

        _clientLoading = false;
        notifyListeners();


        return _clients.map((client) => client['name']!).toList();
      } else {
        _clients = [];
        _clientLoading = false;
        notifyListeners();
        return [];
      }
    } catch (e) {
      print("Error fetching clients: $e");
      _clients = [];
      _clientLoading = false;
      notifyListeners();
      return [];
    }
  }
  void deleteClient(int index) {
    _clients.removeAt(index);
    notifyListeners();
  }

  void restoreClient(int index, Map<String, dynamic> client) {
  //  _clients.insert(index, client);
    notifyListeners();
  }






  String _clientId = '';
  String get getclientId  => _clientId;


  void setclientId(id){


    _clientId = id;
    notifyListeners();

  }

  String _vendorId= '';
  String get getvendorId  => _vendorId;


  void setvendorId(id){


    _vendorId=id;
    notifyListeners();

  }

  bool _employeeLoading = false;
  List<Map<String, String>> _employee = [];

  bool get employeeLoading => _employeeLoading;
  List<Map<String, String>> get employeeList => _employee;

  Future<List<String>> employeelist() async {
    _employeeLoading = true;
    notifyListeners();

    try {
      var resp = await Network.getRequest(endpoint: 'getEmployeeList');

      if (resp != null && resp.containsKey('Employees')) {
        _employee = List<Map<String, String>>.from(
          resp['Employees'].map((employee) => {
            'id': employee['id'].toString(),
            'name': employee['name'].toString(),
            'email': employee['email'].toString(),
            'address': employee['address'].toString(),
            'p_number': employee['p_number'].toString(),
            'adhaar': employee['adhaar'].toString(),
            'pencard':employee['pencard'].toString(),

          }),
        );

        _employeeLoading = false;
        notifyListeners();


        return _employee.map((employee) => employee['name']!).toList();
      } else {
        _employee = [];
        _employeeLoading = false;
        notifyListeners();
        return [];
      }
    } catch (e) {
      print("Error fetching employee: $e");
      _employee = [];
      _employeeLoading = false;
      notifyListeners();
      return [];
    }
  }
  void deleteEmployee(int index) {
    _employee.removeAt(index);
    notifyListeners();
  }

  void restoreEmployee(int index, Map<String, dynamic> employee) {
    //  _clients.insert(index, client);
    notifyListeners();
  }


  static Future<Map<String, dynamic>> DeleteEmp(Map<String, dynamic> data, BuildContext contx) async {
    final sellpro = Provider.of<ClientSignUpProvider>(contx, listen: false);

    try {
      var resp = await Network.postRequestWithHeader(
          endpoint: 'deleteRecord/emp',
          postData: data,
          type: 'form'
      );

      if (resp['status'] == 1) {
       // AppDialog(contx, resp['message']);
      } else {
      //  AppDialog(contx, "Failed to delete: ${resp['message']}");
      }

      return resp;
    } catch (e) {
      print('Error: $e');
     // AppDialog(contx, "Some Technical Error");
      return {"status": 0, "message": "Error: $e"};
    } finally {
      sellpro.setLoading(false);
    }
  }



}


