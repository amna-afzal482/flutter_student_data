import 'package:flutter/material.dart';

class AppDarkTheme {
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,

    primaryColor: Colors.deepPurple,

    scaffoldBackgroundColor: const Color(0xff121212),

    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.deepPurple,
      brightness: Brightness.dark,
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xff1E1E1E),
      foregroundColor: Colors.white,
      centerTitle: true,
      elevation: 0,
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 55),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xff222222),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
    ),

    cardTheme: CardThemeData(
      color: const Color(0xff1F1F1F),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
  );
}
