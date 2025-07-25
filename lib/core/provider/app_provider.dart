import 'package:event_c15_app/core/models/language_model.dart';
import 'package:flutter/material.dart';

class AppProvider extends ChangeNotifier {
  String local = "en";
  ThemeMode theme = ThemeMode.light;

  List<LanguageModel> languageModel = [
    LanguageModel(langCode: 'en', langName: 'English'),
    LanguageModel(langCode: 'ar', langName: 'Arabic')
  ];

  void changeTheme(ThemeMode themeMode) {
    theme = themeMode;
    notifyListeners();
  }

  void changeLanguage(String lang) {
    local = lang;
    notifyListeners();
  }
}
