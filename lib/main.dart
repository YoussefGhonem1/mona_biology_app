import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:mona_biology_app/core/di/injection.dart';
import 'package:mona_biology_app/core/network/session_events.dart';
import 'package:mona_biology_app/core/router/app_router.dart';
import 'package:mona_biology_app/core/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();

  // لو الجلسة أو الجهاز اتبدلوا، رجّع الطالب للدخول.
  // (لاحقًا هنوديه لشاشة الجهاز بدل الدخول. م)
  getIt<SessionEvents>().stream.listen((_) {
    getIt<GoRouter>().go(AppRoutes.login);
  });

  runApp(const App());
}

class App extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'مس منى | أحياء',
      locale: const Locale('ar'),
      supportedLocales: const [Locale('ar')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      routerConfig: getIt<GoRouter>(),
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.light,
    );
  }
}
