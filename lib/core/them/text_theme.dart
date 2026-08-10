import 'package:flutter/material.dart';

class AppTextTheme {
  static const TextTheme lightTextTheme = TextTheme(
    headlineLarge: TextStyle(
      fontFamily: "dana",
      fontSize: 26,
      fontWeight: FontWeight.bold,
      color: Color.fromARGB(255, 255, 255, 255),
    ),
    headlineMedium: TextStyle(
      fontFamily: "dana",
      fontSize: 22,
      fontWeight: FontWeight.w600,
      color: Color.fromARGB(255, 255, 255, 255),
    ),
    bodyLarge: TextStyle(
      fontFamily: "dana",
      fontSize: 16,
      color: Color.fromARGB(221, 255, 255, 255),
    ),
    bodyMedium: TextStyle(
      fontFamily: "dana",
      fontSize: 14,
      color: Color.fromARGB(255, 255, 255, 255),
    ),
    labelLarge: TextStyle(
      fontFamily: "dana",
      fontSize: 14,
      fontWeight: FontWeight.w600,
      color: Colors.white,
    ),
  );

  static const TextTheme darkTextTheme = TextTheme(
    headlineLarge: TextStyle(
      fontSize: 26,
      fontWeight: FontWeight.bold,
      color: Colors.white,
    ),
    bodyLarge: TextStyle(fontSize: 16, color: Colors.white70),
  );
}
