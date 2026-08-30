import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get darkTheme {
    final textTheme = GoogleFonts.dmSansTextTheme(ThemeData.dark().textTheme).copyWith(
      displayLarge: GoogleFonts.dmSans(color: AppColors.textPrimary, fontWeight: FontWeight.bold),
      displayMedium: GoogleFonts.dmSans(color: AppColors.textPrimary, fontWeight: FontWeight.bold),
      displaySmall: GoogleFonts.dmSans(color: AppColors.textPrimary, fontWeight: FontWeight.bold),
      headlineLarge: GoogleFonts.dmSans(color: AppColors.textPrimary, fontWeight: FontWeight.w600),
      headlineMedium: GoogleFonts.dmSans(color: AppColors.textPrimary, fontWeight: FontWeight.w600),
      headlineSmall: GoogleFonts.dmSans(color: AppColors.textPrimary, fontWeight: FontWeight.w600),
      titleLarge: GoogleFonts.dmSans(color: AppColors.textPrimary, fontWeight: FontWeight.w600),
      titleMedium: GoogleFonts.dmSans(color: AppColors.textPrimary, fontWeight: FontWeight.w500),
      titleSmall: GoogleFonts.dmSans(color: AppColors.textPrimary, fontWeight: FontWeight.w500),
      bodyLarge: GoogleFonts.dmSans(color: AppColors.textPrimary),
      bodyMedium: GoogleFonts.dmSans(color: AppColors.textPrimary),
      bodySmall: GoogleFonts.dmSans(color: AppColors.textSecondary),
      labelLarge: GoogleFonts.dmSans(color: AppColors.primary, fontWeight: FontWeight.w600),
      labelMedium: GoogleFonts.dmSans(color: AppColors.textSecondary, fontWeight: FontWeight.w500),
      labelSmall: GoogleFonts.dmSans(color: AppColors.textTertiary),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primary,
        secondary: AppColors.accent,
        surface: AppColors.surface,
        error: AppColors.danger,
        onPrimary: AppColors.background,
        onSecondary: AppColors.background,
        onSurface: AppColors.textPrimary,
        onError: AppColors.textPrimary,
      ),
      textTheme: textTheme,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: AppColors.textPrimary),
        titleTextStyle: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.cardBorder),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surfaceLight,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.divider),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.primary),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.danger),
        ),
        hintStyle: const TextStyle(color: AppColors.textTertiary),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.background,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.surface,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textSecondary,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.divider,
        thickness: 1,
        space: 1,
      ),
    );
  }
}
