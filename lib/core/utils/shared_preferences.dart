import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesUtil {
 

  static Future<void> saveToken( String value) async {
  final String tokenKey = 'auth_token';
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(tokenKey, value);
  }

  static Future<String?> getToken() async {
     final String tokenKey = 'auth_token';
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(tokenKey);
  }

  static Future<void> removeToken() async {
     final String tokenKey = 'auth_token';
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(tokenKey);
  }
}
