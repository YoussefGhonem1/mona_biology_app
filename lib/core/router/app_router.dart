import 'package:go_router/go_router.dart';
import 'package:mona_biology_app/core/router/app_routes.dart';
import 'package:mona_biology_app/core/widgets/placeholder_page.dart';
import 'package:mona_biology_app/core/widgets/widget_gallery_page.dart';
import 'package:mona_biology_app/features/auth/presentation/login_screen.dart';

export 'package:mona_biology_app/core/router/app_routes.dart';

const String _start = String.fromEnvironment('START');

/// المعرض للتطوير بس: شغّله بـ --dart-define=START=gallery
GoRouter createRouter({bool enableGallery = false}) {
  return GoRouter(
    initialLocation: enableGallery && _start == 'gallery'
        ? AppRoutes.gallery
        : AppRoutes.splash,
    routes: [
      // مؤقت لحد ما نعمل شاشة Splash الحقيقية.
      GoRoute(
        path: AppRoutes.splash,
        redirect: (context, state) => AppRoutes.login,
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (context, state) => const PlaceholderPage('Register'),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        builder: (context, state) => const PlaceholderPage('Forgot password'),
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const PlaceholderPage('Home'),
      ),
      if (enableGallery)
        GoRoute(
          path: AppRoutes.gallery,
          builder: (context, state) => const WidgetGalleryPage(),
        ),
    ],
  );
}
