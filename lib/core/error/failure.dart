import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

sealed class Failure extends Equatable {
  const new(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

class NetworkFailure extends Failure {
  const new() : super('لا يوجد اتصال بالإنترنت');
}

class ServerFailure extends Failure {
  const new([super.message = 'حدث خطأ، حاول مرة أخرى']);
}

class UnauthorizedFailure extends Failure {
  const new() : super('بيانات الدخول غير صحيحة');
}

class SessionReplacedFailure extends Failure {
  const new() : super('تم تسجيل الدخول من جهاز آخر، سجّل الدخول من جديد');
}

class DeviceMismatchFailure extends Failure {
  const new()
    : super('هذا الحساب مرتبط بجهاز آخر، تواصل مع الدعم لإعادة ضبط الجهاز');
}

class SubscriptionRequiredFailure extends Failure {
  const new() : super('هذا المحتوى يتطلب اشتراكًا');
}

/// أكواد الأخطاء دي لازم تتفق عليها مع الباك إند.
Failure mapDioException(DioException e) {
  switch (e.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.transformTimeout:
    case DioExceptionType.connectionError:
      return const NetworkFailure();
    case DioExceptionType.badResponse:
      final data = e.response?.data;
      final code = data is Map<String, dynamic> ? data['code'] : null;
      switch (code) {
        case 'SESSION_REPLACED':
          return const SessionReplacedFailure();
        case 'DEVICE_MISMATCH':
          return const DeviceMismatchFailure();
        case 'SUBSCRIPTION_REQUIRED':
          return const SubscriptionRequiredFailure();
      }
      if (e.response?.statusCode == 401) return const UnauthorizedFailure();
      return const ServerFailure();
    case DioExceptionType.cancel:
    case DioExceptionType.badCertificate:
    case DioExceptionType.unknown:
      return const ServerFailure();
  }
}
