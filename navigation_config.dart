// navigation_config.dart
import 'package:auto_route/auto_route.dart';

import '../views/catalog_screen.dart';
import '../views/favorites_screen.dart';

part 'navigation_config.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
        AutoRoute(
          page: CatalogRoute.page,
          path: '/',
          initial: true,
        ),
        AutoRoute(
          page: FavoritesRoute.page,
          path: '/favorites',
        ),
      ];
}
