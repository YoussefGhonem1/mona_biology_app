import 'package:mona_biology_app/core/theme/app_brand.dart';
import 'package:mona_biology_app/core/theme/brands/burgundy_brand.dart';

abstract final class AppBrands {
  static const List<AppBrand> all = [burgundyBrand];

  static AppBrand byId(String id) {
    return all.firstWhere((b) => b.id == id, orElse: () => burgundyBrand);
  }
}

const String _brandId = String.fromEnvironment(
  'BRAND',
  defaultValue: 'burgundy',
);

/// الهوية الفعالة. تتغير بـ --dart-define=BRAND=...
final AppBrand activeBrand = AppBrands.byId(_brandId);
