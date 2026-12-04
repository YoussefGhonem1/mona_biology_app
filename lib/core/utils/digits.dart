/// بيحوّل الأرقام العربية والفارسية لأرقام إنجليزية.
String normalizeDigits(String input) {
  const arabicIndic = '٠١٢٣٤٥٦٧٨٩';
  const easternArabicIndic = '۰۱۲۳۴۵۶۷۸۹';
  final buffer = StringBuffer();
  for (final rune in input.runes) {
    final char = String.fromCharCode(rune);
    final a = arabicIndic.indexOf(char);
    final b = easternArabicIndic.indexOf(char);
    if (a >= 0) {
      buffer.write(a);
    } else if (b >= 0) {
      buffer.write(b);
    } else {
      buffer.write(char);
    }
  }
  return buffer.toString();
}
