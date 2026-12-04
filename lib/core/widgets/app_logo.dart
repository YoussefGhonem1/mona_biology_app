import 'package:flutter/material.dart';
import 'package:mona_biology_app/core/theme/app_palette.dart';
import 'package:mona_biology_app/core/theme/app_spacing.dart';

/// مكان اللوجو. لما يجهز ملف اللوجو نبدّل الأيقونة بـ Image.asset هنا بس.
class AppLogo extends StatelessWidget {
  const new({super.key});

  static const double _size = 72;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: p.primaryContainer,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: SizedBox(
        width: _size,
        height: _size,
        child: Icon(Icons.biotech_outlined, size: 36, color: p.primary),
      ),
    );
  }
}
