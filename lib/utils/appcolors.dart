import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary
  static const Color primary = Color(0xff6D5FFD);
  static const Color primaryLight = Color(0xff8E7BFF);
  static const Color primaryExtraLight = Color(0xffB89CFF);

  // Backgrounds
  static const Color scaffoldBg = Color(0xffF5F7FB);
  static const Color cardBg = Colors.white;

  // Text
  static const Color textPrimary = Color(0xff1E1E1E);
  static const Color textSecondary = Color(0xff757575);
  static const Color textLight = Colors.white;
  static const Color textLightSecondary = Colors.white70;

  // Status
  static const Color success = Color(0xff34C759);
  static const Color error = Color(0xffFF3B30);
  static const Color warning = Color(0xffFF9500);

  // Shadows
  static const Color shadow = Color(0x14000000);

  // Category Icon Background
  static const Color categoryIconBg = Color(0xffF1EEFF);

  // Gradient
  static const LinearGradient primaryGradient =
  LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      primary,
      primaryLight,
      primaryExtraLight,
    ],
  );
}
