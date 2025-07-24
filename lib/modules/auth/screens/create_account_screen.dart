import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:event_c15_app/modules/auth/data/fireabse_auth.dart';
import 'package:event_c15_app/modules/auth/manager/provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:provider/provider.dart';

import '../../../core/provider/app_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/custom_btn_widget.dart';

class CreateAccountScreen extends StatelessWidget {
  const CreateAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    var provider = Provider.of<AppProvider>(context);
    return ChangeNotifierProvider(
      create: (context) => AuthProvider(),
      child: Scaffold(
        body: SafeArea(
          child: Consumer<AuthProvider>(
            builder: (context, authProvider, child) {
              return Form(
                key: authProvider.formKey,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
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
                                          fontFamily: GoogleFonts.jockeyOne()
                                              .fontFamily),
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
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Name is Req";
                          } else {
                            return null;
                          }
                        },
                        controller: authProvider.nameController,
                        decoration: InputDecoration(
                            labelText: "Name", prefixIcon: Icon(Icons.person)),
                      ),
                      SizedBox(
                        height: 24,
                      ),
                      TextFormField(
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Email is Req";
                          } else if (!RegExp(
                                  r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                              .hasMatch(value)) {
                            return "Invalid Email";
                          } else {
                            return null;
                          }
                        },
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
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Password is Req";
                              } else if (value.length < 6) {
                                return "Password must be more than 6 char";
                              } else {
                                return null;
                              }
                            },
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
                      StatefulBuilder(
                        builder: (context, setState) {
                          return TextFormField(
                            validator: (value) {
                              if (value !=
                                  authProvider.passwordController.text) {
                                return "password not match";
                              } else {
                                return null;
                              }
                            },
                            controller: authProvider.rePasswordController,
                            obscureText: authProvider.isShow,
                            decoration: InputDecoration(
                                labelText: "Re Password",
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
                                )
                            ),
                          );
                        },
                      ),
                      SizedBox(
                        height: 24,
                      ),
                      CustomBtnWidget(
                          isLoading: authProvider.isLoading,
                          onPressed: () {
                            authProvider.createAccount(context);
                          },
                          text: "Create Account"),
                      SizedBox(
                        height: 24,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Already Have Account ? "),
                          InkWell(
                            onTap: () {
                              Navigator.pop(context);
                            },
                            child: Text(
                              "Login",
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
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
