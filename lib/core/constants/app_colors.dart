import 'package:flutter/material.dart';
class AppColors {
  AppColors._();
  static const Color primary = Color(0xFF1D1D1F);
  static const Color secondary = Color(0xFF6E6E73);
  static const Color accent = Color(0xFFFF3B30);
  static const Color background = Color(0xFFF5F5F7);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color scaffoldBackground = Color(0xFFF2F2F7);
  static const Color textPrimary = Color(0xFF1D1D1F);
  static const Color textSecondary = Color(0xFF6E6E73);
  static const Color textTertiary = Color(0xFF8E8E93);
  static const Color textOnPrimary = Color(0xFFFFFFFF);
  static const Color cardShadow = Color(0x14000000);
  static const Color divider = Color(0xFFE5E5EA);
  static const Color inputFill = Color(0xFFF2F2F7);
  static const Color inputBorder = Color(0xFFD1D1D6);
  static const Color iconDefault = Color(0xFF8E8E93);
  static const Color success = Color(0xFF34C759);
  static const Color warning = Color(0xFFFF9500);
  static const Color error = Color(0xFFFF3B30);
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1D1D1F), Color(0xFF3A3A3C)],
  );
  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFF3B30), Color(0xFFFF6B6B)],
  );
  static const LinearGradient loginBackgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFF5F5F7), Color(0xFFFFFFFF)],
  );
}
