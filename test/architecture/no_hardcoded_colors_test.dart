import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('no hard-coded colors outside lib/core/theme', () {
    final pattern = RegExp(r'Color\(0x|Colors\.(?!transparent)');
    final offenders = <String>[];

    for (final entity in Directory('lib').listSync(recursive: true)) {
      if (entity is! File || !entity.path.endsWith('.dart')) continue;
      final path = entity.path.replaceAll(r'\', '/');
      if (path.startsWith('lib/core/theme/')) continue;
      final lines = entity.readAsLinesSync();
      for (var i = 0; i < lines.length; i++) {
        if (pattern.hasMatch(lines[i])) offenders.add('$path:${i + 1}');
      }
    }

    expect(
      offenders,
      isEmpty,
      reason: 'استخدم context.palette بدل الألوان المباشرة',
    );
  });
}
