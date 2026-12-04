import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mona_biology_app/core/error/failure.dart';
import 'package:mona_biology_app/core/error/result.dart';
import 'package:mona_biology_app/core/utils/digits.dart';
import 'package:mona_biology_app/features/auth/domain/auth_repository.dart';
import 'package:mona_biology_app/features/auth/domain/auth_validators.dart';

enum LoginStatus { idle, submitting, success, failure }

class LoginState extends Equatable {
  const new({
    this.status = LoginStatus.idle,
    this.failure,
    this.mobileError,
    this.passwordError,
  });

  final LoginStatus status;
  final Failure? failure;
  final String? mobileError;
  final String? passwordError;

  @override
  List<Object?> get props => [status, failure, mobileError, passwordError];
}

class LoginCubit extends Cubit<LoginState> {
  new(this._repository) : super(const LoginState());

  final AuthRepository _repository;

  Future<void> submit({
    required String mobile,
    required String password,
  }) async {
    final normalizedMobile = normalizeDigits(mobile).trim();
    final mobileError = AuthValidators.mobile(normalizedMobile);
    final passwordError = AuthValidators.loginPassword(password);

    if (mobileError != null || passwordError != null) {
      emit(LoginState(mobileError: mobileError, passwordError: passwordError));
      return;
    }

    emit(const LoginState(status: LoginStatus.submitting));
    final result = await _repository.login(
      mobile: normalizedMobile,
      password: password,
    );
    if (isClosed) return;

    switch (result) {
      case Success():
        emit(const LoginState(status: LoginStatus.success));
      case Err(:final failure):
        emit(LoginState(status: LoginStatus.failure, failure: failure));
    }
  }
}
