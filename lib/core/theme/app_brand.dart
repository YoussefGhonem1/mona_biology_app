import 'package:flutter/foundation.dart';
import 'package:mona_biology_app/core/theme/app_palette.dart';

/// هوية كاملة: ألوان الفاتح والغامق + الخطوط.
@immutable
class AppBrand {
  const new({
    required this.id,
    required this.light,
    required this.dark,
    required this.headingFont,
    required this.bodyFont,
  });

  final String id;
  final AppPalette light;
  final AppPalette dark;
  final String headingFont;
  final String bodyFont;
}
