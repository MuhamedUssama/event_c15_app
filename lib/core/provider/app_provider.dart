import 'package:flutter/material.dart';

class AppProvider extends ChangeNotifier {
  String local = "en";
  ThemeMode theme = ThemeMode.light;

  void changeTheme(ThemeMode themeMode) {
    theme = themeMode;
    notifyListeners();
  }

  void changeLanguage(String lang) {
    local = lang;
    notifyListeners();
  }
}
