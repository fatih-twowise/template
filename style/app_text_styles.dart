import 'package:flutter/material.dart';
import '../constants/color_constants.dart';

class AppTextStyles {
  static const String? _fontFamily = null;

  // H1
  static TextStyle get h1Semibold => const TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    fontFamily: _fontFamily,
    color: AppColors.secDark, // Varsayılan renk
  );

  // H2
  static TextStyle get h2Semibold => const TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    fontFamily: _fontFamily,
    color: AppColors.secDark,
  );

  // Sub1
  static TextStyle get sub1Regular => const TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    fontFamily: _fontFamily,
    color: AppColors.secDark,
  );

  static TextStyle get sub1Semibold => const TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    fontFamily: _fontFamily,
    color: AppColors.secDark,
  );

  // Body1
  static TextStyle get body1Regular => const TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    fontFamily: _fontFamily,
    color: AppColors.secDark,
  );

  static TextStyle get body1Semibold => const TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    fontFamily: _fontFamily,
    color: AppColors.secDark,
  );

  static TextStyle get body1Bold => const TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    fontFamily: _fontFamily,
    color: AppColors.secDark,
  );

  // Body2
  static TextStyle get body2Regular => const TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    fontFamily: _fontFamily,
    color: AppColors.secDark,
  );

  static TextStyle get body2Bold => const TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w700,
    fontFamily: _fontFamily,
    color: AppColors.secDark,
  );

  static TextStyle get body2Medium => const TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    fontFamily: _fontFamily,
    color: AppColors.secDark,
  );

  static TextStyle get body2Semibold => const TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    fontFamily: _fontFamily,
    color: AppColors.secDark,
  );

  // Button
  static TextStyle get button => const TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500, // Genelde Medium olur
    fontFamily: _fontFamily,
    color: AppColors.white,
  );

  // Micro
  static TextStyle get microMedium => const TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w500,
    fontFamily: _fontFamily,
    color: AppColors.secGrey,
  );
  
  static TextStyle get microRegular => const TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w400,
    fontFamily: _fontFamily,
    color: AppColors.secGrey,
  );
}