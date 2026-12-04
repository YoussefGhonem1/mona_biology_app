import 'package:go_router/go_router.dart';
import 'package:mona_biology_app/core/widgets/placeholder_page.dart';
import 'package:mona_biology_app/core/widgets/widget_gallery_page.dart';

abstract final class AppRoutes {
  static const String splash = '/splash';
  static const String login = '/login';
  static const String home = '/home';
  static const String gallery = '/gallery';
}

/// الـ gallery للتطوير بس. في prod مش بتتسجل.
GoRouter createRouter({bool enableGallery = false}) {
  return GoRouter(
    initialLocation: enableGallery ? AppRoutes.gallery : AppRoutes.splash,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const PlaceholderPage('Splash'),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const PlaceholderPage('Login'),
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
