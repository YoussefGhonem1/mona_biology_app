import 'package:mona_biology_app/features/auth/auth_strings.dart';
import 'package:mona_biology_app/features/auth/domain/auth_rules.dart';

abstract final class AuthValidators {
  static String? mobile(String value) {
    final v = value.trim();
    if (v.isEmpty) return AuthStrings.mobileRequired;
    if (!AuthRules.mobile.hasMatch(v)) return AuthStrings.mobileInvalid;
    return null;
  }

  /// في الدخول السيرفر يحكم على صحة الباسورد، إحنا بس نتأكد إنه مش فاضي.
  static String? loginPassword(String value) {
    return value.isEmpty ? AuthStrings.passwordRequired : null;
  }
}
