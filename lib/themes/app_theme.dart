import 'package:flutter/material.dart';

class AppTheme {

  static const Color primaryGreen = Color(0xFF032D00);
  static const Color darkBlack = Color(0xFF000000);

  static ThemeData theme = ThemeData(

    scaffoldBackgroundColor: darkBlack,

    primaryColor: primaryGreen,

    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF032D00),
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
      iconTheme: IconThemeData(color: Colors.white),
    ),

    textTheme: const TextTheme(
      bodyMedium: TextStyle(color: Colors.white),
      bodyLarge: TextStyle(color: Colors.white),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryGreen,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(
          horizontal: 30,
          vertical: 15,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),

    cardTheme: const CardThemeData(
      color: Color(0xFF032D00),
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
    ),

  );

}