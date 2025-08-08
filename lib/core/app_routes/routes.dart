import 'package:event_c15_app/modules/auth/screens/create_account_screen.dart';
import 'package:event_c15_app/modules/auth/screens/login_screen.dart';
import 'package:event_c15_app/modules/create_event/ui/create_event_screen.dart';
import 'package:event_c15_app/modules/navigation_layout/navigation_layout_screen.dart';
import 'package:flutter/material.dart';

import '../../modules/splash/screens/splash_screen.dart';
import '../../modules/start/screens/start_screen.dart';

class AppRoutes {
  static Map<String, Widget Function(BuildContext)> routes = {
    splash: (_) => SplashScreen(),
    start: (_) => StartScreen(),
    login: (_) => LoginScreen(),
    createAccount: (_) => CreateAccountScreen(),
    navigationLayout: (_) => const NavigationLayoutScreen(),
    createEvent: (_) => CreateEventScreen(),
  };

  static const String splash = "/";
  static const String start = "/start";
  static const String login = "/login";
  static const String createAccount = "/createAccount";
  static const String navigationLayout = '/navigationLayout';
  static const String createEvent = '/createEventScreen';
}
