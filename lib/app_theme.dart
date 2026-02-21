import 'package:flutter/material.dart';

class AppTheme {
  static const _primaryColor = Color(0xFF6366F1);
  static const _secondaryColor = Color(0xFF8B5CF6);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: _primaryColor,
        primary: _primaryColor,
        secondary: _secondaryColor,
        brightness: Brightness.light,
        surface: Colors.white,
      ),
      scaffoldBackgroundColor: const Color(0xFFF8F9FC),
      appBarTheme: const AppBarTheme(backgroundColor: Color(0xFFF8F9FC), elevation: 0, scrolledUnderElevation: 0),
      textTheme: const TextTheme(
        headlineSmall: TextStyle(fontFamily: 'SF Pro Display', fontWeight: FontWeight.w700),
        titleMedium: TextStyle(fontFamily: 'SF Pro Display', fontWeight: FontWeight.w600),
        bodyMedium: TextStyle(fontFamily: 'SF Pro Text'),
        bodySmall: TextStyle(fontFamily: 'SF Pro Text'),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: _primaryColor,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        ),
      ),
    );
  }
}
