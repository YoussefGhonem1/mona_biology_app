import 'package:flutter_test/flutter_test.dart';
import 'package:mona_biology_app/core/theme/app_palette.dart';
import 'package:mona_biology_app/core/theme/app_theme.dart';
import 'package:mona_biology_app/core/theme/brands/burgundy_brand.dart';

void main() {
  test('light theme exposes the light palette', () {
    final theme = AppTheme.light(burgundyBrand);
    expect(theme.extension<AppPalette>(), burgundyBrand.light);
    expect(theme.colorScheme.primary, burgundyBrand.light.primary);
  });

  test('dark theme exposes the dark palette', () {
    final theme = AppTheme.dark(burgundyBrand);
    expect(theme.extension<AppPalette>(), burgundyBrand.dark);
    expect(theme.scaffoldBackgroundColor, burgundyBrand.dark.background);
  });

  test('app bar uses the background color, not primary', () {
    final theme = AppTheme.light(burgundyBrand);
    expect(theme.appBarTheme.backgroundColor, burgundyBrand.light.background);
  });

  test('lerp at 0 returns the start palette', () {
    expect(
      burgundyBrand.light.lerp(burgundyBrand.dark, 0),
      burgundyBrand.light,
    );
  });
}
