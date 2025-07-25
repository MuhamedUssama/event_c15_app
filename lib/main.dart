import 'package:event_c15_app/core/app_routes/routes.dart';
import 'package:event_c15_app/core/provider/app_provider.dart';
import 'package:event_c15_app/core/theme/app_theme.dart';
import 'package:event_c15_app/l10n/app_localizations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart' hide ChangeNotifierProvider;
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';

// final themeProvider = StateProvider<ThemeMode>(
//   (ref) => ThemeMode.light,
// );
// final languageProvider = StateProvider<String>(
//   (ref) => "en",
// );

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  // timeDilation = 2;
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // var theme = ref.watch(themeProvider);
    // var local = ref.watch(languageProvider);
    return ChangeNotifierProvider<AppProvider>(
      create: (context) => AppProvider(),
      builder: (context, child) {
        var provider = Provider.of<AppProvider>(context);
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Evently',
          localizationsDelegates: [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          locale: Locale(provider.local),
          supportedLocales: [
            Locale('en'),
            Locale('ar'),
          ],
          routes: AppRoutes.routes,
          initialRoute: _getInitialRoute(),
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: provider.theme,
        );
      },
    );
  }

  String _getInitialRoute() {
    if (FirebaseAuth.instance.currentUser != null) {
      return AppRoutes.navigationLayout;
    } else {
      return AppRoutes.start;
    }
  }
}
