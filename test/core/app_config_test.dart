import 'package:flutter_test/flutter_test.dart';
import 'package:mona_biology_app/core/config/app_config.dart';

void main() {
  test('prod flavor is detected', () {
    const config = AppConfig(flavor: Flavor.prod, baseUrl: 'https://x.com');
    expect(config.isProd, isTrue);
  });

  test('dev flavor is not prod', () {
    const config = AppConfig(flavor: Flavor.dev, baseUrl: 'https://x.com');
    expect(config.isProd, isFalse);
  });
}
