import 'package:event_c15_app/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData light = ThemeData(
      scaffoldBackgroundColor: AppColors.lightBackgroundColor,
      primaryColor: AppColors.primaryColor,
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(
            color: Colors.grey,
          )
        ),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide(
              color: Colors.grey,
            )
        ),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide(
              color: Colors.grey,
            )
        ),
      ),
      textTheme: TextTheme(
        bodySmall: TextStyle(color: Colors.black, fontSize: 14),
        bodyMedium: TextStyle(color: Colors.black, fontSize: 16),
        bodyLarge: TextStyle(color: Colors.black, fontSize: 18),
      ));



  static ThemeData dark = ThemeData(
      scaffoldBackgroundColor: AppColors.darkBackgroundColor,
      primaryColor: AppColors.primaryColor,
      inputDecorationTheme: InputDecorationTheme(
        suffixIconColor: Colors.white,
        prefixIconColor: Colors.white,
        labelStyle: TextStyle(
          color: Colors.white
        ),
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide(
              color: AppColors.primaryColor,
            )
        ),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide(
              color: AppColors.primaryColor,
            )
        ),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide(
              color: AppColors.primaryColor,
            )
        ),

      ),

      textTheme: TextTheme(
        bodySmall: TextStyle(color: Colors.white, fontSize: 14),
        bodyMedium: TextStyle(color: Colors.white, fontSize: 16),
        bodyLarge: TextStyle(color: Colors.white, fontSize: 18),
      ));
}
