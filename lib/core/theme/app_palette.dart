import 'package:flutter/material.dart';

@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const new({
    required this.primary,
    required this.onPrimary,
    required this.primaryContainer,
    required this.onPrimaryContainer,
    required this.secondary,
    required this.secondaryContainer,
    required this.accent,
    required this.background,
    required this.surface,
    required this.surfaceContainer,
    required this.outline,
    required this.outlineVariant,
    required this.textPrimary,
    required this.textSecondary,
    required this.success,
    required this.warning,
    required this.danger,
  });

  /// النبيتي: الوضع الفاتح (من تصميم Stitch).
  static const AppPalette light = AppPalette(
    primary: Color(0xFF4A0008),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFF9DCDA),
    onPrimaryContainer: Color(0xFF2B0005),
    secondary: Color(0xFF7F5600),
    secondaryContainer: Color(0xFFFFEEDA),
    accent: Color(0xFFC9953C),
    background: Color(0xFFFBF6EE),
    surface: Color(0xFFFBF6EE),
    surfaceContainer: Color(0xFFEFE8DA),
    outline: Color(0xFF897270),
    outlineVariant: Color(0xFFDCC0BE),
    textPrimary: Color(0xFF2B0005),
    textSecondary: Color(0xFF5C4A48),
    success: Color(0xFF2E7D32),
    warning: Color(0xFFC9953C),
    danger: Color(0xFFBA1A1A),
  );

  /// النبيتي: الوضع الغامق (قيم تقريبية، راجعها مع التصميم).
  static const AppPalette dark = AppPalette(
    primary: Color(0xFFC9953C),
    onPrimary: Color(0xFF2B0005),
    primaryContainer: Color(0xFF4A0008),
    onPrimaryContainer: Color(0xFFF9DCDA),
    secondary: Color(0xFFE8B96A),
    secondaryContainer: Color(0xFF4A3200),
    accent: Color(0xFFC9953C),
    background: Color(0xFF2B0005),
    surface: Color(0xFF3A0610),
    surfaceContainer: Color(0xFF4A0A12),
    outline: Color(0xFF9C7B77),
    outlineVariant: Color(0xFF5E2A2F),
    textPrimary: Color(0xFFF5EBDD),
    textSecondary: Color(0xFFD6C3BD),
    success: Color(0xFF66BB6A),
    warning: Color(0xFFE8B96A),
    danger: Color(0xFFFFB4AB),
  );

  final Color primary;
  final Color onPrimary;
  final Color primaryContainer;
  final Color onPrimaryContainer;
  final Color secondary;
  final Color secondaryContainer;
  final Color accent;
  final Color background;
  final Color surface;
  final Color surfaceContainer;
  final Color outline;
  final Color outlineVariant;
  final Color textPrimary;
  final Color textSecondary;
  final Color success;
  final Color warning;
  final Color danger;

  List<Color> get _colors => [
    primary,
    onPrimary,
    primaryContainer,
    onPrimaryContainer,
    secondary,
    secondaryContainer,
    accent,
    background,
    surface,
    surfaceContainer,
    outline,
    outlineVariant,
    textPrimary,
    textSecondary,
    success,
    warning,
    danger,
  ];

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AppPalette) return false;
    final a = _colors;
    final b = other._colors;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  @override
  int get hashCode => Object.hashAll(_colors);
  @override
  AppPalette copyWith({
    Color? primary,
    Color? onPrimary,
    Color? primaryContainer,
    Color? onPrimaryContainer,
    Color? secondary,
    Color? secondaryContainer,
    Color? accent,
    Color? background,
    Color? surface,
    Color? surfaceContainer,
    Color? outline,
    Color? outlineVariant,
    Color? textPrimary,
    Color? textSecondary,
    Color? success,
    Color? warning,
    Color? danger,
  }) {
    return AppPalette(
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      primaryContainer: primaryContainer ?? this.primaryContainer,
      onPrimaryContainer: onPrimaryContainer ?? this.onPrimaryContainer,
      secondary: secondary ?? this.secondary,
      secondaryContainer: secondaryContainer ?? this.secondaryContainer,
      accent: accent ?? this.accent,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceContainer: surfaceContainer ?? this.surfaceContainer,
      outline: outline ?? this.outline,
      outlineVariant: outlineVariant ?? this.outlineVariant,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      danger: danger ?? this.danger,
    );
  }

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    Color mix(Color a, Color b) => Color.lerp(a, b, t)!;
    return AppPalette(
      primary: mix(primary, other.primary),
      onPrimary: mix(onPrimary, other.onPrimary),
      primaryContainer: mix(primaryContainer, other.primaryContainer),
      onPrimaryContainer: mix(onPrimaryContainer, other.onPrimaryContainer),
      secondary: mix(secondary, other.secondary),
      secondaryContainer: mix(secondaryContainer, other.secondaryContainer),
      accent: mix(accent, other.accent),
      background: mix(background, other.background),
      surface: mix(surface, other.surface),
      surfaceContainer: mix(surfaceContainer, other.surfaceContainer),
      outline: mix(outline, other.outline),
      outlineVariant: mix(outlineVariant, other.outlineVariant),
      textPrimary: mix(textPrimary, other.textPrimary),
      textSecondary: mix(textSecondary, other.textSecondary),
      success: mix(success, other.success),
      warning: mix(warning, other.warning),
      danger: mix(danger, other.danger),
    );
  }
}

extension AppPaletteX on BuildContext {
  AppPalette get palette => Theme.of(this).extension<AppPalette>()!;
}
