import 'package:animate_do/animate_do.dart';
import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:event_c15_app/core/app_routes/routes.dart';
import 'package:event_c15_app/core/provider/app_provider.dart';
import 'package:event_c15_app/core/theme/app_colors.dart';
import 'package:event_c15_app/modules/auth/screens/login_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import '../../../core/widgets/custom_btn_widget.dart';
import '../../../main.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var local = AppLocalizations.of(context)!;
    var provider = Provider.of<AppProvider>(context);
    // var themeMode = ref.watch(themeProvider);
    // var localProv = ref.watch(languageProvider);

    var theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: SizedBox(
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Hero(
                        tag: "logo",
                        child: Image.asset(
                          "assets/logo/app_logo.png",
                          height: 60,
                        )),
                    SizedBox(
                      width: 8,
                    ),
                    Hero(
                      tag: "title",
                      child: Material(
                        color: Colors.transparent,
                        elevation: 0,
                        child: Text('Evently',
                            style: TextStyle(
                                fontSize: 24,
                                color: AppColors.primaryColor,
                                fontWeight: FontWeight.bold,
                                fontFamily:
                                    GoogleFonts.jockeyOne().fontFamily)),
                      ),
                    )
                  ],
                ),
              ),
              Expanded(
                  flex: 5,
                  child: ZoomIn(
                      child: Center(
                          child: Image.asset(
                    "assets/images/being-creative.png",
                    width: 350,
                  )))),
              Expanded(
                child: FadeInLeftBig(
                  child: Text(
                    local.title_start,
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: AppColors.primaryColor),
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: FadeInLeftBig(
                  child: Text(
                    local.description_start,
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
              ),
              Expanded(
                child: Row(
                  textDirection: TextDirection.ltr,
                  children: [
                    Text(
                      "Language",
                      style: theme.textTheme.bodyLarge!
                          .copyWith(fontWeight: FontWeight.bold),
                    ),
                    Spacer(),
                    AnimatedToggleSwitch<String>.rolling(
                      textDirection: TextDirection.ltr,
                      current: provider.local,
                      values: ["ar", "en"],
                      iconList: [
                        Image.asset("assets/icons/ar.png"),
                        Image.asset("assets/icons/en.png"),
                      ],
                      indicatorSize: Size(40, 40),
                      height: 40,
                      style: ToggleStyle(
                          backgroundColor: Colors.transparent,
                          borderColor: AppColors.primaryColor,
                          indicatorColor: AppColors.primaryColor),
                      onChanged: (i) {
                        provider.changeLanguage(i);
                      },
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Row(
                  textDirection: TextDirection.ltr,
                  children: [
                    Text(
                      "Theme",
                      style: theme.textTheme.bodyLarge!
                          .copyWith(fontWeight: FontWeight.bold),
                    ),
                    Spacer(),
                    AnimatedToggleSwitch<ThemeMode>.rolling(
                      textDirection: TextDirection.ltr,
                      current: provider.theme,
                      values: [ThemeMode.light, ThemeMode.dark],
                      iconList: [
                        Image.asset("assets/icons/light.png"),
                        Image.asset(
                          "assets/icons/dark.png",
                          color: provider.theme == ThemeMode.dark
                              ? Colors.white
                              : null,
                        ),
                      ],
                      indicatorSize: Size(40, 40),
                      height: 40,
                      style: ToggleStyle(
                          backgroundColor: Colors.transparent,
                          borderColor: AppColors.primaryColor,
                          indicatorColor: AppColors.primaryColor),
                      onChanged: (value) {
                        provider.changeTheme(value);
                        // ref.read(themeProvider.notifier).state = value;
                      },
                    ),
                  ],
                ),
              ),
              CustomBtnWidget(
                isLoading: false,
                onPressed: () {
                  Navigator.pushReplacement(
                      context,
                      PageRouteBuilder(
                        transitionDuration: Duration(milliseconds: 1000),
                        pageBuilder: (context, animation, secondaryAnimation) {
                          return LoginScreen();
                        },
                      ));
                },
                text: "Let's Start",
              )
            ]),
          ),
        ),
      ),
    );
  }
}
