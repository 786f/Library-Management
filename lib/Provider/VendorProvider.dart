


import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../Api/Netwokr.dart';
import 'client_signup.dart';

class   VendorProvider extends ChangeNotifier {
  bool _vendorLoading = false;
  List<Map<String, String>> _vendors = [];

  bool get vendorLoading => _vendorLoading;

  List<Map<String, String>> get vendorsList => _vendors;
  void setLoading(bool value){
    _vendorLoading=value;
    notifyListeners();
  }


  Future<List<String>> fetchVendorList() async {
    _vendorLoading = true;
    notifyListeners();

    try {
      var resp = await Network.getRequest(endpoint: 'getVendorList');
    //  print("Raw API Response: $resp");

      if (resp != null && resp.containsKey('Vendors')) {
        _vendors = List<Map<String, String>>.from(
          resp['Vendors'].map((vendor) => {
            'id': vendor['id'].toString(),
            'name': vendor['name'].toString(),
          }),
        );
      //  print("Processed Vendors List: $_vendors");

        _vendorLoading = false;
        notifyListeners();

        return _vendors.map((vendor) => vendor['name']!).toList();

      } else {
        _vendors = [];
        _vendorLoading = false;
        notifyListeners();
        return [];
     //   print("No vendors found in API response.");
      }
    } catch (e) {
      print("Error fetching clients: $e");
      _vendors = [];
      _vendorLoading = false;
      notifyListeners();
      return [];
    }

  }


  Future<List<String>> VendorList() async {
    _vendorLoading = true;
    notifyListeners();

    try {
      var resp = await Network.getRequest(endpoint: 'getVendorList/1');
      //  print("Raw API Response: $resp");

      if (resp != null && resp.containsKey('Vendors')) {
        _vendors = List<Map<String, String>>.from(
          resp['Vendors'].map((vendor) => {
            'id': vendor['id'].toString(),
            'name': vendor['name'].toString(),
            'email': vendor['email'].toString(),
            'address': vendor['address'].toString(),
            'p_number': vendor['p_number'].toString(),
          }),
        );
        //  print("Processed Vendors List: $_vendors");

        _vendorLoading = false;
        notifyListeners();

        return _vendors.map((vendor) => vendor['name']!).toList();

      } else {
        _vendors = [];
        _vendorLoading = false;
        notifyListeners();
        return [];
        //   print("No vendors found in API response.");
      }
    } catch (e) {
      print("Error fetching clients: $e");
      _vendors = [];
      _vendorLoading = false;
      notifyListeners();
      return [];
    }

  }
  void deleteVendor(int index) {
    _vendors.removeAt(index);
    notifyListeners();
  }

  void restoreVendor(int index, Map<String, dynamic> vendor) {
    //  _clients.insert(index, client);
    notifyListeners();
  }
  // static Future<Map<String, dynamic>> DeleteVnd(data, contx) async {
  //   final sellpro = Provider.of<ClientSignUpProvider>(contx, listen: false);
  //
  //   try {
  //     var resp = await Network.postRequestWithHeader(endpoint: 'deleteRecord/vendor for vendor}',
  //         postData: data, type: 'form');
  //     if (resp['status'] == 1) {
  //
  //       AppDialog(contx, resp['message']);
  //     }
  //     //print(resp);
  //     return resp;
  //   }
  //   catch (e) {
  //     print('Error $e');
  //     AppDialog(contx, "SomeTechnical Error");
  //     throw Exception('Failed to send data: $e');
  //   }
  //   finally {
  //     sellpro.setLoading(false);
  //   }
  // }


  String _vendorId= '';
  String get getvendorId  => _vendorId;


  void setvendorId(id){


    _vendorId=id;
    notifyListeners();

  }
}