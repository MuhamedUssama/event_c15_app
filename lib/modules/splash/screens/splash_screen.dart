import 'package:animate_do/animate_do.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:event_c15_app/core/theme/app_colors.dart';
import 'package:event_c15_app/modules/start/screens/start_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/app_routes/routes.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ZoomIn(
                        duration: Duration(seconds: 1),
                        child: Bounce(
                            duration: Duration(seconds: 1),
                            child: Hero(
                                tag: "logo",
                                child:
                                    Image.asset("assets/logo/app_logo.png")))),
                    ElasticIn(
                      child: Hero(
                        tag: "title",
                        child: AnimatedTextKit(
                          animatedTexts: [
                            ColorizeAnimatedText(
                              'Evently',
                              textStyle: TextStyle(
                                  fontSize: 40,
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
                          pause: Duration(seconds: 1),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              FadeInUp(
                  onFinish: (direction) {
                    Navigator.pushReplacement(
                        context,
                        PageRouteBuilder(

                          transitionDuration: Duration(seconds: 2),
                          pageBuilder:
                              (context, animation, secondaryAnimation) {
                            return StartScreen();
                          },
                        ));
                  },
                  delay: Duration(seconds: 2),
                  child: Image.asset("assets/logo/route_logo.png"))
            ],
          ),
        ),
      ),
    );
  }
}
