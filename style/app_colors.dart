import 'package:flutter/material.dart';

class AppColors {
  // Background
  static const Color background = Color(0xFF1C1C1E); // Koyu arka plan
  static const Color disable = Color(0xFF9CA3AF);
  static const Color purple = Color(0xFF7C3AED);

  // Primary
  static const Color primaryGreen = Color(0xFFCCF280); // Görseldeki fıstık yeşili
  // Gradient için helper (LinearGradient olarak UI'da kullanılır)
  static const List<Color> greenGradient = [
    Color(0xFFCCF280),
    Color(0xFFEAFFC2),
  ];

  // Secondary
  static const Color secDark = Color(0xFF111827);
  static const Color secDarkGrey = Color(0xFF374151);
  static const Color secGrey = Color(0xFF6B7280);
  static const Color secLightGrey = Color(0xFFE5E7EB);
  static const Color white = Color(0xFFFFFFFF);

  // Error
  static const Color error100 = Color(0xFFEF4444);
  static const Color error10 = Color(0x1AEF4444); // %10 Opacity
}