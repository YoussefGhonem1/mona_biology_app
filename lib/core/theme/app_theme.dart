import 'package:flutter/material.dart';
import 'package:mona_biology_app/core/theme/app_brand.dart';
import 'package:mona_biology_app/core/theme/app_palette.dart';
import 'package:mona_biology_app/core/theme/app_spacing.dart';
import 'package:mona_biology_app/core/theme/app_typography.dart';

abstract final class AppTheme {
  static ThemeData light(AppBrand brand) =>
      _build(brand, brand.light, Brightness.light);

  static ThemeData dark(AppBrand brand) =>
      _build(brand, brand.dark, Brightness.dark);

  static ThemeData _build(AppBrand brand, AppPalette p, Brightness brightness) {
    final textTheme = AppTypography.build(
      headingFont: brand.headingFont,
      bodyFont: brand.bodyFont,
    ).apply(bodyColor: p.textPrimary, displayColor: p.textPrimary);

    final scheme = ColorScheme(
      brightness: brightness,
      primary: p.primary,
      onPrimary: p.onPrimary,
      primaryContainer: p.primaryContainer,
      onPrimaryContainer: p.onPrimaryContainer,
      secondary: p.secondary,
      onSecondary: p.onPrimary,
      secondaryContainer: p.secondaryContainer,
      error: p.danger,
      onError: p.background,
      surface: p.surface,
      onSurface: p.textPrimary,
      surfaceContainer: p.surfaceContainer,
      outline: p.outline,
      outlineVariant: p.outlineVariant,
    );

    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.md),
    );
    OutlineInputBorder fieldBorder(Color color, [double width = 1]) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadius.md),
        borderSide: BorderSide(color: color, width: width),
      );
    }

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      fontFamily: brand.bodyFont,
      scaffoldBackgroundColor: p.background,
      textTheme: textTheme,
      extensions: [p],
      // الـ app bar بلون الـ background مش الـ primary.
      appBarTheme: AppBarTheme(
        backgroundColor: p.background,
        foregroundColor: p.textPrimary,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.headlineMedium,
        shape: Border(bottom: BorderSide(color: p.outlineVariant)),
      ),
      cardTheme: CardThemeData(
        color: p.card,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          side: BorderSide(color: p.outlineVariant),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: p.primary,
          foregroundColor: p.onPrimary,
          minimumSize: const Size.fromHeight(AppSizes.buttonHeight),
          shape: shape,
          textStyle: textTheme.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: p.primary,
          side: BorderSide(color: p.primary),
          minimumSize: const Size.fromHeight(AppSizes.buttonHeight),
          shape: shape,
          textStyle: textTheme.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: p.primary,
          minimumSize: const Size.fromHeight(AppSizes.buttonHeight),
          shape: shape,
          textStyle: textTheme.labelLarge,
        ),
      ),
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: p.card,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        border: fieldBorder(p.outlineVariant),
        enabledBorder: fieldBorder(p.outlineVariant),
        focusedBorder: fieldBorder(p.primary, 1.5),
        errorBorder: fieldBorder(p.danger),
        focusedErrorBorder: fieldBorder(p.danger, 1.5),
        hintStyle: textTheme.bodyMedium?.copyWith(color: p.textSecondary),
        errorStyle: textTheme.labelSmall?.copyWith(color: p.danger),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: p.primary,
        linearTrackColor: p.outlineVariant,
        linearMinHeight: AppSizes.progressHeight,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      dividerTheme: DividerThemeData(
        color: p.outlineVariant,
        thickness: 1,
        space: 1,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: p.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        indicatorColor: p.primaryContainer,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return textTheme.labelSmall?.copyWith(
            color: selected ? p.primary : p.textSecondary,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(color: selected ? p.primary : p.textSecondary);
        }),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: p.card,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: textTheme.headlineMedium,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: p.textPrimary,
        contentTextStyle: textTheme.bodyMedium?.copyWith(color: p.background),
        behavior: SnackBarBehavior.floating,
        shape: shape,
      ),
    );
  }
}
