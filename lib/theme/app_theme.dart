import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // Neon palette inspired by GTA VI / Vice City
  static const Color primary = Color(0xFF00F5FF);       // Electric Cyan
  static const Color secondary = Color(0xFFFF0080);     // Hot Pink
  static const Color accent = Color(0xFFFFD700);        // Gold
  static const Color purple = Color(0xFF9B59FF);        // Electric Purple
  static const Color green = Color(0xFF00FF88);         // Neon Green
  static const Color orange = Color(0xFFFF6B00);        // Neon Orange

  // Background layers
  static const Color bgDark = Color(0xFF030310);
  static const Color bgCard = Color(0xFF080820);
  static const Color bgSurface = Color(0xFF0E0E28);
  static const Color bgLight = Color(0xFF15153A);

  // Text
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFAAA8CC);
  static const Color textMuted = Color(0xFF555580);

  // Borders
  static const Color border = Color(0xFF222250);
  static const Color borderGlow = Color(0xFF00F5FF);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF00F5FF), Color(0xFF9B59FF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const LinearGradient hotGradient = LinearGradient(
    colors: [Color(0xFFFF0080), Color(0xFFFFD700)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const LinearGradient greenGradient = LinearGradient(
    colors: [Color(0xFF00FF88), Color(0xFF00F5FF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const LinearGradient bgGradient = LinearGradient(
    colors: [Color(0xFF030310), Color(0xFF0E0E28)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.bgDark,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primary,
        secondary: AppColors.secondary,
        surface: AppColors.bgSurface,
      ),
      textTheme: GoogleFonts.outfitTextTheme(
        ThemeData.dark().textTheme.copyWith(
          displayLarge: const TextStyle(color: AppColors.textPrimary, fontSize: 56, fontWeight: FontWeight.w900, letterSpacing: -2),
          displayMedium: const TextStyle(color: AppColors.textPrimary, fontSize: 42, fontWeight: FontWeight.w800, letterSpacing: -1),
          displaySmall: const TextStyle(color: AppColors.textPrimary, fontSize: 32, fontWeight: FontWeight.w700),
          headlineLarge: const TextStyle(color: AppColors.textPrimary, fontSize: 28, fontWeight: FontWeight.w700),
          headlineMedium: const TextStyle(color: AppColors.textPrimary, fontSize: 24, fontWeight: FontWeight.w600),
          titleLarge: const TextStyle(color: AppColors.textPrimary, fontSize: 20, fontWeight: FontWeight.w600),
          titleMedium: const TextStyle(color: AppColors.textPrimary, fontSize: 16, fontWeight: FontWeight.w500),
          bodyLarge: const TextStyle(color: AppColors.textSecondary, fontSize: 16, height: 1.6),
          bodyMedium: const TextStyle(color: AppColors.textSecondary, fontSize: 14, height: 1.5),
          labelLarge: const TextStyle(color: AppColors.textPrimary, fontSize: 13, fontWeight: FontWeight.w700, letterSpacing: 2),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardTheme(
        color: AppColors.bgCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: AppColors.border, width: 1),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.bgSurface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        labelStyle: const TextStyle(color: AppColors.textSecondary),
        hintStyle: const TextStyle(color: AppColors.textMuted),
        prefixIconColor: AppColors.textMuted,
        suffixIconColor: AppColors.textMuted,
      ),
    );
  }
}
