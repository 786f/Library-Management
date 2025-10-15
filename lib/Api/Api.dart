import 'dart:convert';
import 'dart:io';
import 'package:http_parser/http_parser.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as https;
import 'package:library_management_system/Api/Netwokr.dart';
import 'package:library_management_system/Provider/VendorProvider.dart';
import 'package:library_management_system/Provider/employee_signup.dart';
import 'package:provider/provider.dart';
import 'package:mime/mime.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../Provider/client_signup.dart';
import '../Provider/login_provider.dart';
import 'local.dart';

class Api {

  static String Baseurl = 'https://dev.techoriginator.com/dev/MpBook/Api_app/';

  static Future<bool> login(uname, passwrod, cntx) async {
    final loginProvider = Provider.of<LoginProvider>(cntx, listen: false);

    Map<String, String> loginData = {
      'email': uname,
      'password': passwrod
    };
    var resps = await httpRequst(
        header: 'null', data: loginData, endpoint: "login");
    // print(resps);
    if (resps['status'] == 1) {
      loginProvider.setLoading(false);
      Local.SetlocalStorageData(
          resps['details']['token'], resps['details']['role']);
      AppDialog(cntx, resps['message']);
      return true;
    }
    else if (resps != null && resps['status'] == 0) {
      loginProvider.setLoading(false);
      AppDialog(cntx, resps['message']);
      return false;
    }
    else {
      loginProvider.setLoading(false);
      AppDialog(cntx, "Technical Error");
      return false;
    }

    loginProvider.setLoading(false);
  }

  static Future<dynamic> httpRequst({
    required header,
    required data,
    required endpoint
  }) async {
    var headers;
    if (header != null) {
      headers = {
        'Content-Type': 'application/x-www-form-urlencoded',
        // 'Authorization': DeviceToken.toString(),
      };
    }
    try {
      final resp = await https.post(
          Uri.parse('${Baseurl}/${endpoint}'),
          headers: headers,
          body: data
      );
      if (resp.statusCode == 200) {
        return jsonDecode(resp.body);
      }
      else {
        return false;
      }
    } catch (e) {
      return false;
    }
  }

  static AppDialog(context, msg) {
    AwesomeDialog(
      context: context,
      dialogType: DialogType.noHeader,
      animType: AnimType.rightSlide,
      // title: 'Dialog Title',
      dismissOnTouchOutside: false,
      desc: msg,
      btnCancelOnPress: () {},
      // btnOkOnPress: () {},
    )
      ..show();
  }

  static Future addCategory(cntx, data) async
  {
    final loginProvider = Provider.of<LoginProvider>(cntx, listen: false);
    try {
      final resp = await Network.postRequest(endpoint: 'addCategory',
          postData: data);
      // print(resp);
      if (resp['status'] == 1) {
        AppDialog(cntx, resp['message']);
      } else {
        AppDialog(cntx, resp['message']);
      }
    } catch (e) {
      throw Exception('Failed to send data: $e');
    }
    finally {
      loginProvider.setLoading(false);
    }
  }

  static Future addSubCategory(cntx, data) async
  {
    final loginProvider = Provider.of<LoginProvider>(cntx, listen: false);
    try {
      final resp = await Network.postRequest(endpoint: 'addSubCategory ',
          postData: data);
      if (resp['status'] == 1) {
        AppDialog(cntx, resp['message']);
      } else {
        AppDialog(cntx, resp['message']);
      }
    } catch (e) {
      throw Exception('Failed to send data: $e');
    }
    finally {
      loginProvider.setLoading(false);
    }
  }

  static Future<List> getCateGory() async {
    // LoginProvider? loginProvider;
    try {
      //
      // if(context!!=null){
      //   loginProvider = Provider.of<LoginProvider>(context,listen: false);
      //   loginProvider.setLoading(true);
      // }
      var resp = await Network.getRequest(endpoint: 'getCategory');
      return resp;
    }
    catch (e) {
      // print('testnew${e}');
      throw Exception('Failed to send data: $e');
      // return{
      //   'status':0,
      //   'message':"Technical Issue",
      // };

    }
    // finally{
    //   if(context!=null){
    //     loginProvider?.setLoading(false);
    //   }
    // }

  }

  static Future<Map<String, dynamic>> SubCategoryList(String Cat_id) async {
    try {
      var resp = await Network.postRequest(endpoint: 'getSubCategory',
          postData: {
            'cat_id': Cat_id
          });
      return resp;
    }
    catch (e) {
      throw Exception('Failed to send data: $e');
    }
  }

  static Future<Map<String, dynamic>> SubSubCategoryList(String subCatId) async {
    try {
      var resp = await Network.postRequest(endpoint: 'SubjectList',
        postData: {
          'subcat_id': subCatId,
        },
      );
      // print('id:${subCatId}');
      //
      // print('sublist: ${resp}');
      return resp;
    } catch (e) {
      throw Exception('Failed to submit: $e');
    }
  }

  static Future<Map<String, dynamic>> addSubject(String subId, String subName) async {
    try {
      var resp = await Network.postRequest(
        endpoint: 'addSubject',
        postData: {
          'sub_id': subId,
          'subject_name': subName,
        },

      );
      print('subject_name: ${subName}');
      return resp;
    } catch (e) {
      throw Exception('Error : $e');
    }
  }




  static Future<Map<String, dynamic>> addBook(data, ) async {
    var url = Uri.parse('${Baseurl}addBooks');
    var request = https.MultipartRequest('POST', url);
    request.headers.addAll({
      'Content-Type': 'multipart/form-data',
      'Authorization': DeviceToken.toString(),
    });
if(data['image']!= null && data['image']) {
  File imageFile = data['image'];
  int imageLength = await imageFile.length();
  String? mimeType = lookupMimeType(imageFile.path);
  var imageStream = https.ByteStream(imageFile.openRead());
  var multipartFile = https.MultipartFile(
    'images',
    imageStream,
    imageLength,
    filename: imageFile.path
        .split('/')
        .last,
    contentType: mimeType != null ? MediaType.parse(mimeType) : null,
  );


  request.files.add(multipartFile);
}
    request.fields['title'] = data['title'] ?? '';
    request.fields['series'] = data['series'] ?? '';
    request.fields['category'] = data['category'] ?? '';
    request.fields['sub_category'] = data['sub_category'] ?? '';
    request.fields['language'] = data['language'] ?? '';
    request.fields['publisheddate'] = data['pdate'] ?? '';
    request.fields['authorname'] = data['authoer_name'] ?? '';
    request.fields['isbn'] = data['isbn'] ?? '';
    request.fields['publication'] = data['publication'] ?? '';
    request.fields['bookedition'] = data['bookedition'] ?? '';
    request.fields['subject'] = data['subject'] ?? '';
    request.fields['price'] = data['price'] ?? '';
    request.fields['class'] = data['class'] is List
        ? (data['class'] as List<String>).join(',')
        : data['class'] ?? '';

    request.fields['subject_id'] = '${data['subject_id'] ?? ''}';

    request.fields.forEach((key, value) {
      print("$key: $value");
    });
    var response = await request.send();
    var responseBody = await response.stream.bytesToString();
    if (response.statusCode == 200) {
      if (response.statusCode == 200) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('class', request.fields['class']!);
        return jsonDecode(responseBody);
      }

      return jsonDecode(responseBody);
    } else {
      return {'success': false, 'message': responseBody};
    }

  }

  static Future<List> BookListing() async {
    try {
      var resp = await Network.getRequest(endpoint: 'booklist');
     //  print(resp);
      return resp['bookList'];
    }
    catch (e) {
      throw Exception('Failed to send data: $e');
    }


  }





  static Future<void> AddVendor(data, contx) async {
    final signpro = Provider.of<ClientSignUpProvider>(contx, listen: false);
    try {
      var resp = await Network.postRequestWithHeader(endpoint: 'addVendor',
          postData: data, type: 'form');
      AppDialog(contx, resp['message']);
      // return resp;
    }
    catch (e) {
      AppDialog(contx, "SomeTechnical Error");
      throw Exception('Failed to send data: $e');
    }
    finally {
      signpro.setLoading(false);
    }
  }


  static Future<Map<String, dynamic>> AddEmployee(data, contx) async {
    final signpro = Provider.of<ClientSignUpProvider>(contx, listen: false);
    try {

      var resp = await Network.postRequestWithHeader(endpoint: 'registration',
          postData: data, type: 'form');
      print(resp);
      AppDialog(contx, resp['message']);
      return resp;

    }
    catch (e) {
      AppDialog(contx, "SomeTechnical Error");
      throw Exception('Failed to send data: $e');
    }
    finally {
      signpro.setLoading(false);
    }
  }




  static Future<Map<String, dynamic>> AddClient(data, contx) async {
    final signpro = Provider.of<ClientSignUpProvider>(contx, listen: false);
    try {
      var resp = await Network.postRequestWithHeader(endpoint: 'addClient',
          postData: data, type: 'form');
      AppDialog(contx, resp['message']);
      return resp;
    }
    catch (e) {
      AppDialog(contx, "SomeTechnical Error");
      throw Exception('Failed to send data: $e');
    }
    finally {
      signpro.setLoading(false);
    }
  }

  static Future<Map<String, dynamic>> AddBookStock(data, contx) async {
    final stockpro = Provider.of<VendorProvider>(contx, listen: false);

    try {
      var resp = await Network.postRequestWithHeader(endpoint: 'addStocks',
          postData: data, type: 'form');

      if (resp['status'] == 1) {
        //AppDialog(contx,"Stock Added Successfully");
        AppDialog(contx, resp['message']);
      }

      //print(resp);
      return resp;
    }
    catch (e) {
      print('Error $e');
      AppDialog(contx, "SomeTechnical Error");
      throw Exception('Failed to send data: $e');
    }
    finally {
      stockpro.setLoading(false);
    }
  }




  static Future<Map<String, dynamic>> SellBook(data, contx) async {
    final sellpro = Provider.of<ClientSignUpProvider>(contx, listen: false);
    try {
      var resp = await Network.postRequestWithHeader(endpoint: 'sellBook',
          postData: data, type: 'form');
      if (resp['status'] == 1) {
        //AppDialog(contx,"Order Completed");
        AppDialog(contx, resp['message']);
      }
      //print(resp);
      return resp;
    }
    catch (e) {
      print('Error $e');
      AppDialog(contx, "SomeTechnical Error");
      throw Exception('Failed to send data: $e');
    }
    finally {
      sellpro.setLoading(false);
    }
  }


  static Future<Map<String, dynamic>> DeleteEmp(id, BuildContext contx) async {
 // final sellpro = Provider.of<ClientSignUpProvider>(contx, listen: false);
    try {
      var resp = await Network.postRequestWithHeader(
          endpoint: 'deleteRecord/emp',
          postData: {'id': id},
          type: 'form'
      );

      print("$resp");

      if (resp['status'] == 1) {
        AppDialog(contx, resp['message']);
      } else {
        AppDialog(contx, "Failed to delete: ${resp['message']}");
      }

      return resp;
    } catch (e) {
      print('Error: $e');
      AppDialog(contx, "Some Technical Error");
      return {"status": 0, "message": "Error: $e"};
    }
    // finally {
    //   sellpro.setLoading(false);
    // }

  }
  static Future<Map<String, dynamic>> DeleteCln(id, BuildContext contx) async {
    // final sellpro = Provider.of<ClientSignUpProvider>(contx, listen: false);
    try {
      print("$id");
      var resp = await Network.postRequestWithHeader(
          endpoint: 'deleteRecord/client',
          postData: {'id': id},
          type: 'form'
      );

      print("$resp");

      if (resp['status'] == 1) {
        AppDialog(contx, resp['message']);
      } else {
        AppDialog(contx, "Failed to delete: ${resp['message']}");
      }

      return resp;
    } catch (e) {
      print('Error: $e');
      AppDialog(contx, "Some Technical Error");
      return {"status": 0, "message": "Error: $e"};
    }
    // finally {
    //   sellpro.setLoading(false);
    // }

  }


  static Future<Map<String, dynamic>> DeleteVnd(id, BuildContext contx) async {
   // final sellpro = Provider.of<VendorProvider>(contx, listen: false);

    try {
      var resp = await Network.postRequestWithHeader(
          endpoint: 'deleteRecord/vendor',
          postData: {'id': id},
          type: 'form'
      );

      if (resp['status'] == 1) {
        AppDialog(contx, resp['message']);
      } else {
        AppDialog(contx, "Failed to delete: ${resp['message']}");
      }

      return resp;
    } catch (e) {
      print('Error: $e');
      AppDialog(contx, "Some Technical Error");
      return {"status": 0, "message": "Error: $e"};
    }
    // finally {
    //   sellpro.setLoading(false);
    // }
  }
  static Future<List<dynamic>> fetchTransactionHistory(BuildContext context, {required String startDate, required String endDate,}) async {
    final String url =
        'https://dev.techoriginator.com/dev/MpBook/Api_app/TransactionHistory?start=$startDate&end=$endDate';

    try {
      final response = await https.get(

        Uri.parse(url),

        headers: {
          'Authorization': DeviceToken.toString(),
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        print(response.body);
        final List<dynamic> data = json.decode(response.body);
        print(data);
        return data;

      } else {
        print(response);
        throw Exception('Failed to fetch data: ${response.statusCode}');
      }
    } catch (e) {
      print(e);
      throw Exception('Failed to fetch transaction history: $e');
    }
  }


  static Future<Map<String, dynamic>> sellBooks(data) async {
    var url = Uri.parse('${Baseurl}sellBook');


    var request = https.MultipartRequest('POST', url);
    request.headers.addAll({

      'Authorization': DeviceToken.toString(),
    });

    request.fields['b_id'] = data['book_id'] ?? '';
    request.fields['v_id'] = data['vendor_id'] ?? '';
    request.fields['qty'] = data['quantity '] ?? '';
    request.fields['price'] = data['Price'] ?? '';
    request.fields['cl_id'] = data['Client_id '] ?? '';

    var response = await request.send();
    var responseBody = await response.stream.bytesToString();
    if (response.statusCode == 200) {
      return jsonDecode(responseBody);
    } else {
      return {'success': false, 'message': 'Failed to sell book'};
    }
  }

  static getVendorList() {}


}
