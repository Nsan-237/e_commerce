import 'package:flutter/material.dart';

class AppColors {
  // Primary — Orange (matches design)
  static const Color primary = Color(0xFFE07B54);
  static const Color primaryDark = Color(0xFFBF5C38);
  static const Color primaryLight = Color(0xFFFFF0EB);

  // Accent – Purple banner (Home screen)
  static const Color accent = Color(0xFF553DC4);

  // Backgrounds
  static const Color background = Color(0xFFFFFFFF);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color cardBg = Color(0xFFF5F5F5);
  static const Color inputBg = Color(0xFFF7F7F7);

  // Text
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textHint = Color(0xFFBDBDBD);

  // Status
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFFC107);
  static const Color error = Color(0xFFF44336);
  static const Color info = Color(0xFF2196F3);

  // Border
  static const Color border = Color(0xFFE0E0E0);
  static const Color divider = Color(0xFFF5F5F5);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFFE07B54), Color(0xFFF5A486)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient bannerGradient = LinearGradient(
    colors: [Color(0xFF553DC4), Color(0xFF7B68EE)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
