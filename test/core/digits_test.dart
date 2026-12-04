import 'package:flutter_test/flutter_test.dart';
import 'package:mona_biology_app/core/utils/digits.dart';

void main() {
  test('converts Arabic-Indic digits to ASCII', () {
    expect(normalizeDigits('٠١٠١٢٣٤٥٦٧٨'), '01012345678');
  });

  test('leaves other characters untouched', () {
    expect(normalizeDigits('abc 123'), 'abc 123');
  });
}
