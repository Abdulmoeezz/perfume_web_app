import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const cream = Color(0xFFFAF7F2);
  static const beige = Color(0xFFF0EAE0);
  static const beige2 = Color(0xFFE5DDD0);
  static const sand = Color(0xFFC9B99A);
  static const gold = Color(0xFFA8895A);
  static const dark = Color(0xFF2C2416);
  static const mid = Color(0xFF6B5C45);
  static const text = Color(0xFF3D3022);
  static const white = Color(0xFFFFFFFF);

  static const menBottle = Color(0xFF8B6B4A);
  static const womenBottle = Color(0xFFC9908A);
  static const unisexBottle = Color(0xFF7A9A8A);

  static const menBg = Color(0xFFEDE6DB);
  static const womenBg = Color(0xFFF5EAE8);
  static const unisexBg = Color(0xFFE8EDE8);
}

class AppTheme {
  static ThemeData get theme => ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.cream,
        colorScheme: ColorScheme.light(
          primary: AppColors.gold,
          secondary: AppColors.sand,
          surface: AppColors.white,
          onPrimary: AppColors.white,
          onSecondary: AppColors.dark,
          onSurface: AppColors.text,
        ),
        textTheme: GoogleFonts.jostTextTheme().copyWith(
          displayLarge: GoogleFonts.cormorantGaramond(
            fontSize: 48, fontWeight: FontWeight.w300, color: AppColors.dark,
          ),
          displayMedium: GoogleFonts.cormorantGaramond(
            fontSize: 36, fontWeight: FontWeight.w400, color: AppColors.dark,
          ),
          displaySmall: GoogleFonts.cormorantGaramond(
            fontSize: 28, fontWeight: FontWeight.w400, color: AppColors.dark,
          ),
          headlineMedium: GoogleFonts.cormorantGaramond(
            fontSize: 22, fontWeight: FontWeight.w500, color: AppColors.dark,
          ),
          titleLarge: GoogleFonts.jost(
            fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.dark,
          ),
          bodyLarge: GoogleFonts.jost(
            fontSize: 15, fontWeight: FontWeight.w400, color: AppColors.text,
          ),
          bodyMedium: GoogleFonts.jost(
            fontSize: 13, fontWeight: FontWeight.w400, color: AppColors.mid,
          ),
          labelSmall: GoogleFonts.jost(
            fontSize: 11, fontWeight: FontWeight.w500,
            letterSpacing: 1.4, color: AppColors.mid,
          ),
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: AppColors.cream.withOpacity(0.95),
          elevation: 0,
          scrolledUnderElevation: 1,
          shadowColor: AppColors.beige2,
          iconTheme: const IconThemeData(color: AppColors.dark),
          titleTextStyle: GoogleFonts.cormorantGaramond(
            fontSize: 26, fontWeight: FontWeight.w500, color: AppColors.dark,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.dark,
            foregroundColor: AppColors.white,
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
            textStyle: GoogleFonts.jost(
              fontSize: 12, fontWeight: FontWeight.w500, letterSpacing: 1.4,
            ),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(2)),
            elevation: 0,
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.dark,
            side: const BorderSide(color: AppColors.sand),
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
            textStyle: GoogleFonts.jost(
              fontSize: 12, fontWeight: FontWeight.w500, letterSpacing: 1.4,
            ),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(2)),
          ),
        ),
        cardTheme: CardThemeData(
          color: AppColors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
            side: const BorderSide(color: AppColors.beige, width: 1),
          ),
        ),
        dividerTheme: const DividerThemeData(color: AppColors.beige2, thickness: 1),
        chipTheme: ChipThemeData(
          backgroundColor: AppColors.white,
          selectedColor: AppColors.dark,
          labelStyle: GoogleFonts.jost(fontSize: 12, letterSpacing: 0.5),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          shape: const StadiumBorder(side: BorderSide(color: AppColors.beige2)),
          side: const BorderSide(color: AppColors.beige2),
        ),
      );
}
