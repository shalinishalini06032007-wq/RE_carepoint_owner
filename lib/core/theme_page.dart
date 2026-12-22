
import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryColor = Color(0xFFB3262D);
  static const Color backgroundColor = Color(0xFFF5F1E8);
  static const Color surfaceColor = Color(0xFFFFFFFF);
  static const Color textColor = Color(0xFF171717);

  static ThemeData lightTheme = ThemeData(
    fontFamily: 'roboto',
    useMaterial3: true,
    scaffoldBackgroundColor: backgroundColor,
    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryColor,
      surface: surfaceColor,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: backgroundColor,
      foregroundColor: textColor,
      elevation: 0,
    ),
  );
}
