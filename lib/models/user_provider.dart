import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserProvider extends ChangeNotifier {
  static const String _usernameKey = 'username_key';

  String _username = '';
  String get username => _username;

  UserProvider() {
    _loadUsername();
  }

  void _loadUsername() async {
    final pref = await SharedPreferences.getInstance();
    _username = pref.getString(_usernameKey) ?? '';
    notifyListeners();
  }

  Future<void> saveUsername(String name) async {
    _username = name;
    notifyListeners();

    final pref = await SharedPreferences.getInstance();
    await pref.setString(_usernameKey, name);
  }
}
