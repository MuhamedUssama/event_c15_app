import 'package:event_c15_app/modules/tabs/home_tab/ui/home_tab.dart';
import 'package:event_c15_app/modules/tabs/love_tab/ui/love_tab.dart';
import 'package:event_c15_app/modules/tabs/maps_tab/ui/maps_tab.dart';
import 'package:event_c15_app/modules/tabs/profile_tab/ui/profile_tab.dart';
import 'package:flutter/material.dart';

class NavigationLayoutProvider extends ChangeNotifier {
  int currentIndex = 0;

  List<Widget> tabs = [HomeTab(), MapsTab(), LoveTab(), ProfileTab()];

  void changeTab(int index) {
    currentIndex = index;
    notifyListeners();
  }
}
