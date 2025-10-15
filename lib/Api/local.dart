import 'package:shared_preferences/shared_preferences.dart';
var gettoken;
var pre;
var DeviceToken;
var userRole;
class Local{
  static  Future<bool> GetlocalStorageData() async {
    pre = await SharedPreferences.getInstance();
    DeviceToken = pre.getString("token");
    userRole = pre.getString("role");
    if (DeviceToken != null && DeviceToken != "") {
      // isloggedin=true;
      return true;
    }
    else {
      return false;
    }
  }
  static SetlocalStorageData(token,role) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString("token", token);
    prefs.setString("role", role);
  }

}