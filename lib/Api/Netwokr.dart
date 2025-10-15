import 'dart:convert';

import 'package:http/http.dart' as https;
import 'package:library_management_system/Api/Api.dart';

import 'local.dart';
class Network {
  // final String baseUrl=Api;
  static Future<dynamic> getRequest({required String endpoint}) async {
    String nEndoint = Api.Baseurl + endpoint;
    try {
      final response = await https.get(Uri.parse(nEndoint)
      );
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Failed to load data:'
            ' ${response.statusCode} ${response.reasonPhrase}');
      }
    } catch (e) {
      throw Exception('Error during GET request: $e');
    }
  }

  static Future<Map<String, dynamic>> postRequestWithHeader
      (
      {required String endpoint, required postData, required String type}) async {
    String nEndoint = Api.Baseurl + endpoint;
    var hader;
    if (type == "json") {
      hader = {
        'Content-Type': 'application/json',
        'Authorization': DeviceToken.toString(),
      };
    } else {
      hader = {
        // 'Content-Type': 'multipart/form-data',
        'Authorization': DeviceToken.toString(),
      };
    }
    try {
      final response = await https.post(Uri.parse(nEndoint),
        body: postData,
        headers: hader,
      );
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Failed to load data:'
            ' ${response.statusCode} ${response.reasonPhrase}');
      }
    } catch (e) {
      throw Exception('Error during Post request: $e');
    }
  }

  static Future<Map<String, dynamic>> postRequest(
      {required String endpoint, required postData}) async {
    String nEndoint = Api.Baseurl + endpoint;
    try {
      final response = await https.post(Uri.parse(nEndoint),
        body: postData,
      );
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Failed to load data:'
            ' ${response.statusCode} ${response.reasonPhrase}');
      }
    } catch (e) {
      throw Exception('Error during GET request: $e');
    }
  }

}