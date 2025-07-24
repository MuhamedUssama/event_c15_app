import 'package:animate_do/animate_do.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:event_c15_app/core/app_routes/routes.dart';
import 'package:event_c15_app/core/provider/app_provider.dart';
import 'package:event_c15_app/core/widgets/custom_btn_widget.dart';
import 'package:event_c15_app/modules/auth/manager/provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_colors.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    var provider = Provider.of<AppProvider>(context);
    return ChangeNotifierProvider(
      create: (context) => AuthProvider(),
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Consumer<AuthProvider>(
              builder: (context, authProvider, child) {
                return Column(
                  children: [
                    Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Hero(
                            tag: "logo",
                            child: Image.asset(
                              "assets/logo/app_logo.png",
                              width: 100,
                            ),
                          ),
                          Hero(
                            tag: "title",
                            child: Material(
                              color: Colors.transparent,
                              elevation: 0,
                              child: AnimatedTextKit(
                                animatedTexts: [
                                  ColorizeAnimatedText(
                                    'Evently',
                                    textStyle: TextStyle(
                                        fontSize: 30,
                                        fontWeight: FontWeight.bold,
                                        fontFamily:
                                            GoogleFonts.jockeyOne().fontFamily),
                                    colors: [
                                      AppColors.primaryColor,
                                      Colors.white,
                                      AppColors.primaryColor,
                                      AppColors.primaryColor,
                                    ],
                                  ),
                                ],
                                repeatForever: true,
                                isRepeatingAnimation: true,
                                // pause: Duration(seconds: 1),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 24,
                    ),
                    TextFormField(
                      controller: authProvider.emailController,
                      decoration: InputDecoration(
                          labelText: "Email",
                          prefixIcon: FittedBox(
                              fit: BoxFit.scaleDown,
                              child:
                                  SvgPicture.asset("assets/icons/mail.svg"))),
                    ),
                    SizedBox(
                      height: 24,
                    ),
                    StatefulBuilder(
                      builder: (context, setState) {
                        return TextFormField(
                          controller: authProvider.passwordController,
                          obscureText: authProvider.isShow,
                          decoration: InputDecoration(
                              labelText: "Password",
                              prefixIcon: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: SvgPicture.asset(
                                      "assets/icons/password.svg")),
                              suffixIcon: InkWell(
                                onTap: () {
                                  authProvider.isShow = !authProvider.isShow;
                                  setState.call(() {});
                                },
                                child: Icon(
                                  !authProvider.isShow
                                      ? EvaIcons.eye
                                      : EvaIcons.eye_off,
                                  // color: Color(0xff7B7B7B),
                                ),
                              )),
                        );
                      },
                    ),
                    SizedBox(
                      height: 24,
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        "Forget Password?",
                        style: TextStyle(
                            color: AppColors.primaryColor,
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
                            decorationColor: AppColors.primaryColor,
                            fontStyle: FontStyle.italic),
                      ),
                    ),
                    SizedBox(
                      height: 24,
                    ),
                    CustomBtnWidget(
                        isLoading: authProvider.isLoading,
                        onPressed: () {
                          authProvider.login(context);
                        },
                        text: "Login"),
                    SizedBox(
                      height: 24,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Don’t Have Account ? "),
                        InkWell(
                          overlayColor: WidgetStatePropertyAll(
                              AppColors.primaryColor.withOpacity(0.4)),
                          onTap: () {
                            Navigator.pushNamed(
                                context, AppRoutes.createAccount);
                          },
                          child: Text(
                            "Create Account",
                            style: TextStyle(
                                color: AppColors.primaryColor,
                                fontWeight: FontWeight.bold,
                                decoration: TextDecoration.underline,
                                decorationColor: AppColors.primaryColor,
                                fontStyle: FontStyle.italic),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 24,
                    ),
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
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
