import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static String idStr = "id";
  static String tokenStr = "token";
  static String emailStr = "email";
  static String isLoginStr = "login";

  // Save a string value to shared preferences
  static saveStringValue(String key, String value) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, value);
  }

  // Save a boolean value to shared preferences
  static saveBooleanValue(String key, bool value) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool(key, value);
  }
static saveIntValue(String key, int value) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setInt(key, value);
  }


  // Get a boolean value from shared preferences
  static getBoolValue(String key) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    bool? value = prefs.getBool(key);
    return value;
  }

  // Get a string value from shared preferences
  static getStringValue(String key) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString(key);
    return token;
  }

  static Future<bool> removeValue(String key) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return await prefs.remove(key);
  }
}
