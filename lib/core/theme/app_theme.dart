import 'package:flutter/material.dart';

class AppTheme {
  static final lightTheme = ThemeData(
    primaryColor: const Color(0xFF4A90E2),
    secondaryHeaderColor: const Color(0xFFF5A623),
    scaffoldBackgroundColor: const Color(0xFFF8F9FA),
    backgroundColor: const Color(0xFFFFFFFF),
    cardColor: const Color(0xFFFFFFFF),
    textTheme: const TextTheme(
      displayLarge: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: Color(0xFF333333),
      ),
      displayMedium: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: Color(0xFF333333),
      ),
      bodyLarge: TextStyle(
        fontSize: 18,
        color: Color(0xFF333333),
      ),
      bodyMedium: TextStyle(
        fontSize: 16,
        color: Color(0xFF666666),
      ),
      bodySmall: TextStyle(
        fontSize: 14,
        color: Color(0xFF999999),
      ),
    ),
    buttonTheme: ButtonThemeData(
      buttonColor: const Color(0xFF4A90E2),
      textTheme: ButtonTextTheme.primary,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF4A90E2),
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      ),
    ),
    colorScheme: ColorScheme.fromSwatch(
      primarySwatch: Colors.blue,
    ).copyWith(
      secondary: const Color(0xFFF5A623),
    ),
  );

  static const Color primaryColor = Color(0xFF4A90E2);
  static const Color secondaryColor = Color(0xFFF5A623);
  static const Color successColor = Color(0xFF7ED321);
  static const Color errorColor = Color(0xFFD0021B);
  static const Color warningColor = Color(0xFFF8E71C);
  static const Color infoColor = Color(0x4A90E2);
  static const Color backgroundColor = Color(0xFFF8F9FA);
  static const Color cardColor = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF333333);
  static const Color textSecondary = Color(0xFF666666);
  static const Color textTertiary = Color(0xFF999999);
  static const Color borderColor = Color(0xFFE0E0E0);
  static const Color dividerColor = Color(0xFFF0F0F0);
}