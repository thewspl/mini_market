import 'package:flutter/material.dart';
class AuthProvider extends ChangeNotifier {
  String _userName = '';
  bool _isLoggedIn = false;
  String get userName => _userName;
  bool get isLoggedIn => _isLoggedIn;
  String? login(String name, String password) {
    if (name.trim().isEmpty) {
      return 'Lütfen isminizi girin';
    }
    if (password.isEmpty) {
      return 'Lütfen şifrenizi girin';
    }
    if (password.length < 4) {
      return 'Şifre en az 4 karakter olmalı';
    }
    _userName = name.trim();
    _isLoggedIn = true;
    notifyListeners();
    return null; 
  }
  void logout() {
    _userName = '';
    _isLoggedIn = false;
    notifyListeners();
  }
}
