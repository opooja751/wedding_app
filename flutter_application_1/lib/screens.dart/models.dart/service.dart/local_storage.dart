// ignore_for_file: non_constant_identifier_names, prefer_typing_uninitialized_variables, depend_on_referenced_packages, unused_import

import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static Future<void> saveEmail(String email) async {
    final prefs = await SharedPreferences.getInstance(); // ✅ Await this
    await prefs.setString('email', email);
  }

  static Future<String?> getEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('email');
  }
}
