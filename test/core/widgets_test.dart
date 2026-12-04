import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mona_biology_app/core/constants/app_strings.dart';
import 'package:mona_biology_app/core/widgets/widgets.dart';

import '../helpers/pump_app.dart';

void main() {
  group('AppButton', () {
    testWidgets('shows label and fires onPressed', (tester) async {
      var taps = 0;
      await pumpApp(
        tester,
        AppButton(label: 'تسجيل الدخول', onPressed: () => taps++),
      );
      await tester.tap(find.text('تسجيل الدخول'));
      expect(taps, 1);
    });

    testWidgets('loading hides label and ignores taps', (tester) async {
      var taps = 0;
      await pumpApp(
        tester,
        AppButton(label: 'حفظ', onPressed: () => taps++, isLoading: true),
      );
      expect(find.text('حفظ'), findsNothing);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      await tester.tap(find.byType(FilledButton));
      expect(taps, 0);
    });
  });

  group('AppTextField', () {
    testWidgets('password toggle shows and hides text', (tester) async {
      await pumpApp(
        tester,
        const AppTextField(label: 'كلمة المرور', obscureText: true),
      );
      TextField field() => tester.widget<TextField>(find.byType(TextField));
      expect(field().obscureText, isTrue);
      await tester.tap(find.byIcon(Icons.visibility_outlined));
      await tester.pump();
      expect(field().obscureText, isFalse);
    });
  });

  group('AppStatusChip', () {
    testWidgets('renders its label in dark mode too', (tester) async {
      await pumpApp(
        tester,
        const AppStatusChip(label: 'مشترك', tone: AppTone.success),
        mode: ThemeMode.dark,
      );
      expect(find.text('مشترك'), findsOneWidget);
    });
  });

  group('AppErrorView', () {
    testWidgets('retry button calls onRetry', (tester) async {
      var retries = 0;
      await pumpApp(tester, AppErrorView(onRetry: () => retries++));
      await tester.tap(find.text(AppStrings.retry));
      expect(retries, 1);
    });
  });
}
