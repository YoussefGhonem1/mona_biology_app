import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mona_biology_app/core/theme/app_theme.dart';
import 'package:mona_biology_app/core/theme/brands/burgundy_brand.dart';

Future<void> pumpApp(
  WidgetTester tester,
  Widget child, {
  ThemeMode mode = ThemeMode.light,
}) {
  return tester.pumpWidget(
    MaterialApp(
      locale: const Locale('ar'),
      supportedLocales: const [Locale('ar')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: AppTheme.light(burgundyBrand),
      darkTheme: AppTheme.dark(burgundyBrand),
      themeMode: mode,
      home: Scaffold(body: child),
    ),
  );
}
