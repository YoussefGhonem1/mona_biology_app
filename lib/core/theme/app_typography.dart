import 'package:flutter/material.dart';

abstract final class AppTypography {
  static TextTheme build({
    required String headingFont,
    required String bodyFont,
  }) {
    TextStyle heading(double size, double line, FontWeight weight) => TextStyle(
      fontFamily: headingFont,
      fontSize: size,
      height: line / size,
      fontWeight: weight,
    );
    TextStyle body(double size, double line, FontWeight weight) => TextStyle(
      fontFamily: bodyFont,
      fontSize: size,
      height: line / size,
      fontWeight: weight,
    );

    return TextTheme(
      displayMedium: heading(28, 38, FontWeight.w700),
      headlineLarge: heading(22, 32, FontWeight.w700),
      headlineMedium: heading(18, 26, FontWeight.w700),
      titleMedium: heading(16, 24, FontWeight.w600),
      bodyLarge: body(16, 26, FontWeight.w400),
      bodyMedium: body(14, 22, FontWeight.w400),
      labelLarge: heading(14, 20, FontWeight.w600),
      labelSmall: body(12, 18, FontWeight.w500),
    );
  }
}
