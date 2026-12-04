import 'package:flutter_test/flutter_test.dart';
import 'package:mona_biology_app/core/error/failure.dart';
import 'package:mona_biology_app/features/auth/auth_strings.dart';
import 'package:mona_biology_app/features/auth/data/mock_auth_repository.dart';
import 'package:mona_biology_app/features/auth/presentation/login_cubit.dart';

void main() {
  late LoginCubit cubit;

  setUp(() {
    cubit = LoginCubit(MockAuthRepository(delay: Duration.zero));
  });

  tearDown(() => cubit.close());

  test('empty input gives field errors and stays idle', () async {
    await cubit.submit(mobile: '', password: '');
    expect(cubit.state.status, LoginStatus.idle);
    expect(cubit.state.mobileError, AuthStrings.mobileRequired);
    expect(cubit.state.passwordError, AuthStrings.passwordRequired);
  });

  test('invalid mobile gives mobileInvalid', () async {
    await cubit.submit(mobile: '12345', password: 'abc');
    expect(cubit.state.mobileError, AuthStrings.mobileInvalid);
  });

  test('success emits submitting then success', () async {
    final expectation = expectLater(
      cubit.stream,
      emitsInOrder([
        const LoginState(status: LoginStatus.submitting),
        const LoginState(status: LoginStatus.success),
      ]),
    );
    await cubit.submit(mobile: '01012345678', password: 'secret');
    await expectation;
  });

  test('Arabic digits are accepted', () async {
    await cubit.submit(mobile: '٠١٠١٢٣٤٥٦٧٨', password: 'secret');
    expect(cubit.state.status, LoginStatus.success);
  });

  test('wrong password gives UnauthorizedFailure', () async {
    await cubit.submit(
      mobile: '01012345678',
      password: MockAuthRepository.wrongPassword,
    );
    expect(cubit.state.status, LoginStatus.failure);
    expect(cubit.state.failure, const UnauthorizedFailure());
  });

  test('bound device gives DeviceMismatchFailure', () async {
    await cubit.submit(
      mobile: MockAuthRepository.deviceMismatchMobile,
      password: 'secret',
    );
    expect(cubit.state.failure, const DeviceMismatchFailure());
  });
}
