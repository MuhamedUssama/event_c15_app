import 'package:flutter/material.dart';

class HomeTabProvider extends ChangeNotifier {
  int currentIndex = 0;

  void changeCategory(int index) {
    currentIndex = index;
    notifyListeners();
  }
}
