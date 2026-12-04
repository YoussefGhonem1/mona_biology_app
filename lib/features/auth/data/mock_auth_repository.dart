import 'package:mona_biology_app/core/error/failure.dart';
import 'package:mona_biology_app/core/error/result.dart';
import 'package:mona_biology_app/features/auth/domain/auth_repository.dart';
import 'package:mona_biology_app/features/auth/domain/auth_session.dart';

/// بديل مؤقت لحد ما الباك إند يجهز. حسابات التجربة:
/// - أي موبايل صحيح + أي باسورد: نجاح
/// - الباسورد "wrong": بيانات غير صحيحة
/// - 01000000000: الجهاز مرتبط بجهاز آخر
/// - 01000000001: لا يوجد اتصال
class MockAuthRepository implements AuthRepository {
  new({this.delay = const Duration(milliseconds: 600)});

  static const String deviceMismatchMobile = '01000000000';
  static const String offlineMobile = '01000000001';
  static const String wrongPassword = 'wrong';

  final Duration delay;

  @override
  Future<Result<AuthSession>> login({
    required String mobile,
    required String password,
  }) async {
    await Future<void>.delayed(delay);
    if (mobile == offlineMobile) {
      return const Err<AuthSession>(NetworkFailure());
    }
    if (mobile == deviceMismatchMobile) {
      return const Err<AuthSession>(DeviceMismatchFailure());
    }
    if (password == wrongPassword) {
      return const Err<AuthSession>(UnauthorizedFailure());
    }
    return const Success<AuthSession>(
      AuthSession(accessToken: 'mock-token', studentName: 'يوسف'),
    );
  }
}
