import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserProvider extends ChangeNotifier {
  String _username = "";

  String get username => _username;

  // Muat nama dari SharedPreferences
  Future<void> loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    _username = prefs.getString("username") ?? "";
    notifyListeners();
  }

  // Simpan nama pengguna
  Future<void> saveUsername(String name) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("username", name);
    _username = name;
    notifyListeners();
  }
}