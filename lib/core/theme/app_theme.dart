import 'package:flutter/material.dart';

class AppColors {
  static const background   = Color(0xFF0A0A0F);
  static const card         = Color(0xFF14141F);
  static const purple       = Color(0xFF7B2FBE);
  static const purpleLight  = Color(0xFF9B59D6);
  static const green        = Color(0xFF39FF14);
  static const red          = Color(0xFFE74C3C);
  static const textPrimary  = Color(0xFFF0F0F0);
  static const textSecondary= Color(0xFF888888);
  static const border       = Color(0xFF2A2A3A);
}

class AppTheme {
  static ThemeData get dark => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.purple,
      secondary: AppColors.purpleLight,
      surface: AppColors.card,
      error: AppColors.red,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.purple,
        foregroundColor: AppColors.textPrimary,
        minimumSize: const Size(double.infinity, 56),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        textStyle: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.purple,
        side: const BorderSide(color: AppColors.purple, width: 2),
        minimumSize: const Size(double.infinity, 56),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        textStyle: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
        ),
      ),
    ),
    cardTheme: CardThemeData(
      color: AppColors.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppColors.border),
      ),
      elevation: 0,
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(
        fontSize: 48, fontWeight: FontWeight.bold,
        color: AppColors.textPrimary, letterSpacing: 6,
      ),
      headlineMedium: TextStyle(
        fontSize: 24, fontWeight: FontWeight.bold,
        color: AppColors.textPrimary,
      ),
      bodyLarge: TextStyle(
        fontSize: 16, color: AppColors.textPrimary,
      ),
      bodyMedium: TextStyle(
        fontSize: 14, color: AppColors.textSecondary,
      ),
    ),
  );
}
