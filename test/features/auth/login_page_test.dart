import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mona_biology_app/core/error/failure.dart';
import 'package:mona_biology_app/features/auth/auth_strings.dart';
import 'package:mona_biology_app/features/auth/data/mock_auth_repository.dart';
import 'package:mona_biology_app/features/auth/presentation/login_cubit.dart';
import 'package:mona_biology_app/features/auth/presentation/login_page.dart';

import '../../helpers/pump_app.dart';

Future<void> pumpLogin(WidgetTester tester) {
  return pumpApp(
    tester,
    BlocProvider(
      create: (_) => LoginCubit(MockAuthRepository(delay: Duration.zero)),
      child: const LoginPage(),
    ),
  );
}

Future<void> tapLogin(WidgetTester tester) async {
  final button = find.byType(FilledButton);
  await tester.ensureVisible(button);
  await tester.tap(button);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('empty submit shows validation errors', (tester) async {
    await pumpLogin(tester);
    await tapLogin(tester);
    expect(find.text(AuthStrings.mobileRequired), findsOneWidget);
    expect(find.text(AuthStrings.passwordRequired), findsOneWidget);
  });

  testWidgets('bound-device account shows the error banner', (tester) async {
    await pumpLogin(tester);
    await tester.enterText(
      find.byType(TextField).at(0),
      MockAuthRepository.deviceMismatchMobile,
    );
    await tester.enterText(find.byType(TextField).at(1), 'secret');
    await tapLogin(tester);
    expect(find.text(const DeviceMismatchFailure().message), findsOneWidget);
  });
}
