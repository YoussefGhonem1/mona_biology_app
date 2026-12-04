import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:mona_biology_app/core/config/app_config.dart';
import 'package:mona_biology_app/core/network/dio_client.dart';
import 'package:mona_biology_app/core/network/session_events.dart';
import 'package:mona_biology_app/core/network/token_storage.dart';
import 'package:mona_biology_app/core/router/app_router.dart';

final GetIt getIt = GetIt.instance;

Future<void> configureDependencies() async {
  getIt
    ..registerSingleton<AppConfig>(AppConfig.fromEnvironment())
    ..registerLazySingleton<FlutterSecureStorage>(FlutterSecureStorage.new)
    ..registerLazySingleton<TokenStorage>(() => SecureTokenStorage(getIt()))
    ..registerLazySingleton<SessionEvents>(SessionEvents.new)
    ..registerLazySingleton<Dio>(
      () => createDio(config: getIt(), tokens: getIt(), events: getIt()),
    )
    ..registerLazySingleton<GoRouter>(createRouter);
}
