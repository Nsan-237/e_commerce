import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTheme {
  static TextTheme _textTheme(Color bodyColor) =>
      GoogleFonts.poppinsTextTheme().apply(bodyColor: bodyColor, displayColor: bodyColor);

  static ThemeData get lightTheme {
    const textColor = AppColors.textPrimary;
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      textTheme: _textTheme(textColor),
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.light,
        primary: AppColors.primary,
        secondary: AppColors.accent,
        surface: AppColors.surface,
        error: AppColors.error,
      ),
      scaffoldBackgroundColor: AppColors.background,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: true,
        scrolledUnderElevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
        titleTextStyle: GoogleFonts.poppins(
          fontWeight: FontWeight.w600,
          fontSize: 18,
          color: AppColors.textPrimary,
        ),
      ),
      elevatedButtonTheme: _elevatedBtn(AppColors.primary),
      outlinedButtonTheme: _outlinedBtn(),
      inputDecorationTheme: _inputDecor(AppColors.border, AppColors.textSecondary, AppColors.textHint),
      cardTheme: CardThemeData(
        color: AppColors.cardBg,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      bottomNavigationBarTheme: _bottomNavTheme(AppColors.surface),
    );
  }

  static ThemeData get darkTheme {
    const bg = Color(0xFF121212);
    const surface = Color(0xFF1E1E1E);
    const card = Color(0xFF252525);
    const textPrimary = Color(0xFFF5F5F5);
    const textSecondary = Color(0xFFAAAAAA);
    const textHint = Color(0xFF666666);
    const borderColor = Color(0xFF333333);

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      textTheme: _textTheme(textPrimary),
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.dark,
        primary: AppColors.primary,
        secondary: AppColors.accent,
        surface: surface,
        error: AppColors.error,
      ),
      scaffoldBackgroundColor: bg,
      appBarTheme: AppBarTheme(
        backgroundColor: bg,
        elevation: 0,
        centerTitle: true,
        scrolledUnderElevation: 0,
        iconTheme: const IconThemeData(color: textPrimary),
        titleTextStyle: GoogleFonts.poppins(
          fontWeight: FontWeight.w600,
          fontSize: 18,
          color: textPrimary,
        ),
      ),
      elevatedButtonTheme: _elevatedBtn(AppColors.primary),
      outlinedButtonTheme: _outlinedBtn(),
      inputDecorationTheme: _inputDecor(borderColor, textSecondary, textHint),
      cardTheme: CardThemeData(
        color: card,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      bottomNavigationBarTheme: _bottomNavTheme(surface),
      dialogTheme: DialogThemeData(
        backgroundColor: surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }

  // ─── Shared helpers ─────────────────────────────────

  static ElevatedButtonThemeData _elevatedBtn(Color color) =>
      ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          elevation: 0,
          minimumSize: const Size(double.infinity, 50),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          textStyle: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 16),
        ),
      );

  static OutlinedButtonThemeData _outlinedBtn() =>
      OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          side: const BorderSide(color: AppColors.border, width: 1),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          textStyle: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 16),
        ),
      );

  static InputDecorationTheme _inputDecor(Color border, Color secondary, Color hint) =>
      InputDecorationTheme(
        filled: false,
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(28), borderSide: BorderSide(color: border)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(28), borderSide: BorderSide(color: border)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(28), borderSide: const BorderSide(color: AppColors.primary, width: 1.5)),
        errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(28), borderSide: const BorderSide(color: AppColors.error)),
        floatingLabelStyle: GoogleFonts.poppins(color: secondary, fontSize: 14),
        hintStyle: GoogleFonts.poppins(color: hint, fontSize: 14),
        labelStyle: GoogleFonts.poppins(color: secondary, fontSize: 14),
        suffixIconColor: hint,
      );

  static BottomNavigationBarThemeData _bottomNavTheme(Color bg) =>
      BottomNavigationBarThemeData(
        backgroundColor: bg,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: const Color(0xFFBDBDBD),
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        selectedLabelStyle: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 12),
        unselectedLabelStyle: GoogleFonts.poppins(fontSize: 12),
      );
}
