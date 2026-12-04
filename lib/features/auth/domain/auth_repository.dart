import 'package:mona_biology_app/core/error/result.dart';
import 'package:mona_biology_app/features/auth/domain/auth_session.dart';

abstract interface class AuthRepository {
  Future<Result<AuthSession>> login({
    required String mobile,
    required String password,
  });
}
