import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';

import '../constants/app_colors.dart';

class AppTheme {

  static ThemeData darkTheme = ThemeData(

    useMaterial3: true,

    brightness: Brightness.dark,

    scaffoldBackgroundColor:
    AppColors.background,

    fontFamily:
    GoogleFonts.cairo().fontFamily,

    appBarTheme: const AppBarTheme(

      centerTitle: true,

      backgroundColor:
      AppColors.card,
    ),

    cardTheme: CardThemeData(

      color: AppColors.card,

      elevation: 4,

      shape: RoundedRectangleBorder(

        borderRadius:
        BorderRadius.circular(20),
      ),
    ),

    inputDecorationTheme:
    InputDecorationTheme(

      filled: true,

      fillColor: AppColors.field,

      labelStyle: const TextStyle(
        color: AppColors.subText,
      ),

      enabledBorder: OutlineInputBorder(

        borderRadius:
        BorderRadius.circular(15),

        borderSide: const BorderSide(
          color: Colors.white24,
        ),
      ),

      focusedBorder: OutlineInputBorder(

        borderRadius:
        BorderRadius.circular(15),

        borderSide: const BorderSide(
          color: AppColors.primary,
          width: 2,
        ),
      ),
    ),

    elevatedButtonTheme:
    ElevatedButtonThemeData(

      style: ElevatedButton.styleFrom(

        backgroundColor:
        AppColors.primary,

        foregroundColor:
        Colors.black,

        minimumSize:
        const Size(double.infinity, 55),

        shape: RoundedRectangleBorder(

          borderRadius:
          BorderRadius.circular(15),
        ),
      ),
    ),
  );
}