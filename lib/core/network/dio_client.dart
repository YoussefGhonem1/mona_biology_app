import 'package:dio/dio.dart';
import 'package:mona_biology_app/core/config/app_config.dart';
import 'package:mona_biology_app/core/network/interceptors.dart';
import 'package:mona_biology_app/core/network/session_events.dart';
import 'package:mona_biology_app/core/network/token_storage.dart';

Dio createDio({
  required AppConfig config,
  required TokenStorage tokens,
  required SessionEvents events,
}) {
  final dio = Dio(
    BaseOptions(
      baseUrl: config.baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 20),
      headers: {'Accept': 'application/json'},
    ),
  );
  dio.interceptors.addAll([
    AuthInterceptor(tokens),
    SessionInterceptor(events),
    if (!config.isProd) LogInterceptor(),
  ]);
  return dio;
}
