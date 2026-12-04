import 'package:dio/dio.dart';
import 'package:mona_biology_app/core/error/failure.dart';
import 'package:mona_biology_app/core/network/session_events.dart';
import 'package:mona_biology_app/core/network/token_storage.dart';

class AuthInterceptor extends Interceptor {
  new(this._tokens);

  final TokenStorage _tokens;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await _tokens.read();
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }
}

class SessionInterceptor extends Interceptor {
  new(this._events);

  final SessionEvents _events;

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final failure = mapDioException(err);
    if (failure is SessionReplacedFailure || failure is DeviceMismatchFailure) {
      _events.emit(failure);
    }
    handler.next(err);
  }
}
