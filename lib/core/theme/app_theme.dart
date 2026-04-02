import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // Brand
  static const orange = Color(0xFFF47F18);
  static const orangeLight = Color(0xFFFFF4E8);
  static const orangeMid = Color(0xFFFDE4C0);
  static const orangeDark = Color(0xFFC9610A);

  // Backgrounds
  static const bg = Color(0xFFF4F6FB);
  static const bg2 = Color(0xFFEEF1F8);
  static const panel = Color(0xFFFFFFFF);

  // Text
  static const text = Color(0xFF0C1220);
  static const text2 = Color(0xFF2D3A4F);
  static const muted = Color(0xFF5A6A82);
  static const muted2 = Color(0xFF93A3B8);
  static const muted3 = Color(0xFFC8D2DF);

  // States
  static const green = Color(0xFF0FB974);
  static const greenSoft = Color(0xFFE7FAF2);
  static const blue = Color(0xFF2563EB);
  static const blueSoft = Color(0xFFEFF4FF);
  static const red = Color(0xFFEF4444);
  static const redSoft = Color(0xFFFFF0F0);

  // Dark
  static const dark = Color(0xFF0C1220);
  static const dark2 = Color(0xFF1A2436);
  static const dark3 = Color(0xFF243045);

  // Borders
  static const border = Color(0xFFE4E9F2);
  static const border2 = Color(0xFFEDF1F8);
}

class AppTheme {
  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.orange,
        primary: AppColors.orange,
        surface: AppColors.panel,
        background: AppColors.bg,
      ),
      scaffoldBackgroundColor: AppColors.bg,
      textTheme: GoogleFonts.dmSansTextTheme().copyWith(
        displayLarge: GoogleFonts.dmSans(fontSize: 32, fontWeight: FontWeight.w800, color: AppColors.text),
        displayMedium: GoogleFonts.dmSans(fontSize: 26, fontWeight: FontWeight.w800, color: AppColors.text),
        titleLarge: GoogleFonts.dmSans(fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.text),
        titleMedium: GoogleFonts.dmSans(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.text),
        titleSmall: GoogleFonts.dmSans(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.text),
        bodyLarge: GoogleFonts.dmSans(fontSize: 15, fontWeight: FontWeight.w400, color: AppColors.text),
        bodyMedium: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w400, color: AppColors.text2),
        bodySmall: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.muted),
        labelLarge: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.text),
        labelMedium: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.muted),
        labelSmall: GoogleFonts.dmSans(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.muted, letterSpacing: 0.8),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.bg.withOpacity(0.96),
        elevation: 0,
        scrolledUnderElevation: 0.5,
        centerTitle: false,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        titleTextStyle: GoogleFonts.dmSans(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.text),
        iconTheme: const IconThemeData(color: AppColors.text),
      ),
      cardTheme: CardTheme(
        color: AppColors.panel,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: AppColors.border2),
        ),
        margin: EdgeInsets.zero,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.panel,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.orange, width: 1.5),
        ),
        hintStyle: GoogleFonts.dmSans(color: AppColors.muted2, fontSize: 15),
        labelStyle: GoogleFonts.dmSans(color: AppColors.text2, fontSize: 13, fontWeight: FontWeight.w600),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.orange,
          foregroundColor: Colors.white,
          elevation: 0,
          minimumSize: const Size(double.infinity, 52),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          textStyle: GoogleFonts.dmSans(fontSize: 15, fontWeight: FontWeight.w700),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.text,
          side: const BorderSide(color: AppColors.border, width: 1.5),
          minimumSize: const Size(double.infinity, 52),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          textStyle: GoogleFonts.dmSans(fontSize: 15, fontWeight: FontWeight.w700),
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Colors.white,
        selectedItemColor: AppColors.orange,
        unselectedItemColor: AppColors.muted2,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        selectedLabelStyle: TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
        unselectedLabelStyle: TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
      ),
      dividerTheme: const DividerThemeData(color: AppColors.border2, thickness: 1, space: 0),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: CupertinoPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        },
      ),
    );
  }
}
