// Implementation example using shared_preferences
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

abstract class LocalStorage {
  Future<void> saveToken(String token);
  Future<String?> getToken();
  /*Future<void> saveUser(User user);*/
  /*Future<User?> getUser();*/
  Future<void> clearAll();
}


class SharedPrefStorage implements LocalStorage {
  @override
  Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('auth_token', token);
  }

  @override
  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('auth_token');
  }

  // @override
  // Future<void> saveUser(User user) async {
  //   final prefs = await SharedPreferences.getInstance();
  //   await prefs.setString('user_data', jsonEncode(user.toJson()));
  // }
  //
  // @override
  // Future<User?> getUser() async {
  //   final prefs = await SharedPreferences.getInstance();
  //   final data = prefs.getString('user_data');
  //   return data != null ? User.fromJson(jsonDecode(data)) : null;
  // }

  @override
  Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}