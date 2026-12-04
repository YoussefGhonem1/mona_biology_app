import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mona_biology_app/core/error/failure.dart';

DioException badResponse(int status, [Object? data]) {
  final options = RequestOptions(path: '/x');
  return DioException(
    requestOptions: options,
    type: DioExceptionType.badResponse,
    response: Response(requestOptions: options, statusCode: status, data: data),
  );
}

void main() {
  group('mapDioException', () {
    test('connection error -> NetworkFailure', () {
      final e = DioException(
        requestOptions: RequestOptions(path: '/x'),
        type: DioExceptionType.connectionError,
      );
      expect(mapDioException(e), isA<NetworkFailure>());
    });

    test('SESSION_REPLACED code -> SessionReplacedFailure', () {
      final e = badResponse(403, {'code': 'SESSION_REPLACED'});
      expect(mapDioException(e), isA<SessionReplacedFailure>());
    });

    test('DEVICE_MISMATCH code -> DeviceMismatchFailure', () {
      final e = badResponse(403, {'code': 'DEVICE_MISMATCH'});
      expect(mapDioException(e), isA<DeviceMismatchFailure>());
    });

    test('401 without code -> UnauthorizedFailure', () {
      expect(mapDioException(badResponse(401)), isA<UnauthorizedFailure>());
    });

    test('500 -> ServerFailure', () {
      expect(mapDioException(badResponse(500)), isA<ServerFailure>());
    });
  });
}
