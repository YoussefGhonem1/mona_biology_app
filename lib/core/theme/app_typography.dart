import 'package:flutter/material.dart';

abstract final class AppTypography {
  static const String headingFont = 'Cairo';
  static const String bodyFont = 'Tajawal';

  static const TextTheme textTheme = TextTheme(
    displayMedium: TextStyle(
      fontFamily: headingFont,
      fontSize: 28,
      height: 38 / 28,
      fontWeight: FontWeight.w700,
    ),
    headlineLarge: TextStyle(
      fontFamily: headingFont,
      fontSize: 22,
      height: 32 / 22,
      fontWeight: FontWeight.w700,
    ),
    headlineMedium: TextStyle(
      fontFamily: headingFont,
      fontSize: 18,
      height: 26 / 18,
      fontWeight: FontWeight.w700,
    ),
    titleMedium: TextStyle(
      fontFamily: headingFont,
      fontSize: 16,
      height: 24 / 16,
      fontWeight: FontWeight.w600,
    ),
    bodyLarge: TextStyle(
      fontFamily: bodyFont,
      fontSize: 16,
      height: 26 / 16,
      fontWeight: FontWeight.w400,
    ),
    bodyMedium: TextStyle(
      fontFamily: bodyFont,
      fontSize: 14,
      height: 22 / 14,
      fontWeight: FontWeight.w400,
    ),
    labelLarge: TextStyle(
      fontFamily: headingFont,
      fontSize: 14,
      height: 20 / 14,
      fontWeight: FontWeight.w600,
    ),
    labelSmall: TextStyle(
      fontFamily: bodyFont,
      fontSize: 12,
      height: 18 / 12,
      fontWeight: FontWeight.w500,
    ),
  );
}
