import 'package:flutter_test/flutter_test.dart';
import 'package:mona_biology_app/core/theme/app_palette.dart';
import 'package:mona_biology_app/core/theme/app_theme.dart';

void main() {
  test('light theme exposes the light palette', () {
    final theme = AppTheme.light();
    expect(theme.extension<AppPalette>(), AppPalette.light);
    expect(theme.colorScheme.primary, AppPalette.light.primary);
  });

  test('dark theme exposes the dark palette', () {
    final theme = AppTheme.dark();
    expect(theme.extension<AppPalette>(), AppPalette.dark);
    expect(theme.scaffoldBackgroundColor, AppPalette.dark.background);
  });

  test('lerp at 0 and 1 returns the endpoints', () {
    expect(AppPalette.light.lerp(AppPalette.dark, 0), AppPalette.light);
    final end = AppPalette.light.lerp(AppPalette.dark, 1);
    expect(end.primary, AppPalette.dark.primary);
  });
}
