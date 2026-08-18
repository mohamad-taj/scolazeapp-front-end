import 'package:flutter/material.dart';

class AppTheme {
  // الألوان الأساسية من تصميمك
  static const Color mainColor = Color(0xFF6E0CAA);
  
  // ألوان الوضع الفاتح
  static const Color lightBg = Color(0xFFF5F3FF);
  
  // ألوان الوضع الداكن
  static const Color darkBg = Color(0xFF1E0A3C);
  static const Color darkCard = Color(0xFF2A1050);

  static final light = ThemeData(
    brightness: Brightness.light,
    primaryColor: mainColor,
    scaffoldBackgroundColor: lightBg,
    cardColor: Colors.white,
    appBarTheme: const AppBarTheme(
      backgroundColor: mainColor,
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
    ),
  );

  static final dark = ThemeData(
    brightness: Brightness.dark,
    primaryColor: mainColor,
    scaffoldBackgroundColor: darkBg,
    cardColor: darkCard,
    appBarTheme: const AppBarTheme(
      backgroundColor: darkBg,
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
    ),
  );
}