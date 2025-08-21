import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // Brand
  static const Color gold = Color(0xFFF4CD30);
  static const Color navy = Color(0xFF000B57);
  static const Color black = Colors.black;
  static const Color white = Colors.white;

  // Accents
  static const Color silver = Color(0xFFC0C0C0);
}

TextTheme _luxuryTextTheme(Brightness brightness, Locale? locale) {
  final isArabic = (locale?.languageCode.toLowerCase() == 'ar');

  // Headings: Cinzel (Latin) / Noto Naskh Arabic (Arabic)
  final heading = isArabic
      ? GoogleFonts.notoNaskhArabic(
          fontWeight: FontWeight.w700, height: 1.2)
      : GoogleFonts.cinzel(
          fontWeight: FontWeight.w700, height: 1.2);

  // Body: Tajawal (Arabic) / Poppins (Latin)
  final body = isArabic
      ? GoogleFonts.tajawal(height: 1.3)
      : GoogleFonts.poppins(height: 1.3);

  final base = TextTheme(
    displayLarge: heading.copyWith(fontSize: 48),
    displayMedium: heading.copyWith(fontSize: 40),
    displaySmall: heading.copyWith(fontSize: 34),
    headlineLarge: heading.copyWith(fontSize: 30),
    headlineMedium: heading.copyWith(fontSize: 26),
    headlineSmall: heading.copyWith(fontSize: 22),
    titleLarge: heading.copyWith(fontSize: 20, fontWeight: FontWeight.w600),
    titleMedium: body.copyWith(fontSize: 16, fontWeight: FontWeight.w600),
    titleSmall: body.copyWith(fontSize: 14, fontWeight: FontWeight.w600),
    bodyLarge: body.copyWith(fontSize: 16),
    bodyMedium: body.copyWith(fontSize: 14),
    bodySmall: body.copyWith(fontSize: 12),
    labelLarge: body.copyWith(fontSize: 14, fontWeight: FontWeight.w600),
    labelMedium: body.copyWith(fontSize: 12, fontWeight: FontWeight.w600),
    labelSmall: body.copyWith(fontSize: 11, fontWeight: FontWeight.w600),
  );

  return base;
}

class AppTheme {
  static ThemeData light(Locale? locale) {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.navy,
        brightness: Brightness.light,
        primary: AppColors.navy,
        secondary: AppColors.silver,
      ),
      scaffoldBackgroundColor: AppColors.white,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.white,
        foregroundColor: AppColors.navy,
        elevation: 0,
      ),
    );

    return base.copyWith(
      textTheme: _luxuryTextTheme(Brightness.light, locale),
      iconTheme: const IconThemeData(color: AppColors.navy),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.navy,
          foregroundColor: AppColors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        ),
      ),
    );
  }

  static ThemeData dark(Locale? locale) {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.gold,
        secondary: AppColors.silver,
      ),
      scaffoldBackgroundColor: AppColors.black,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.black,
        foregroundColor: AppColors.gold,
        elevation: 0,
      ),
    );

    return base.copyWith(
      textTheme: _luxuryTextTheme(Brightness.dark, locale),
      iconTheme: const IconThemeData(color: AppColors.gold),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.gold,
          foregroundColor: AppColors.black,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        ),
      ),
    );
  }
}
