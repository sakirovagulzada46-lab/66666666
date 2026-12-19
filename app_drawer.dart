// app_drawer.dart
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:food_catalog/settings_viewmodel.dart';
import 'package:provider/provider.dart';

import '../../navigation/navigation_config.gr.dart';
import '../../viewmodels/settings_viewmodel.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final currentRoute = context.router.current.name;

    return Drawer(
      child: Column(
        children: [
          const UserAccountsDrawerHeader(
            decoration: BoxDecoration(
              color: Colors.deepOrange,
            ),
            accountName: Text(
              'Food Catalog',
              style: TextStyle(fontSize: 20),
            ),
            accountEmail: Text('Каталог вкусных блюд'),
            currentAccountPicture: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(
                Icons.restaurant,
                color: Colors.deepOrange,
                size: 35,
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Каталог блюд'),
            selected: currentRoute == 'CatalogRoute',
            onTap: () {
              Navigator.pop(context);
              context.router
                  .replace(const CatalogRoute() as PageRouteInfo<Object?>);
            },
          ),
          ListTile(
            leading: const Icon(Icons.favorite),
            title: const Text('Избранное'),
            selected: currentRoute == 'FavoritesRoute',
            onTap: () {
              Navigator.pop(context);
              context.router
                  .replace(const FavoritesRoute() as PageRouteInfo<Object?>);
            },
          ),
          const Divider(),
          Consumer<SettingsViewModel>(
            builder: (context, settings, child) {
              return SwitchListTile(
                secondary: const Icon(Icons.dark_mode),
                title: const Text('Тёмная тема'),
                value: settings!.isDarkTheme,
                onChanged: settings?.changeTheme,
              );
            },
          ),
        ],
      ),
    );
  }
}

class FavoritesRoute {
  const FavoritesRoute();
}

extension on Object? {
  bool get isDarkTheme => null;

  void changeTheme(bool value) {}
}

class CatalogRoute {
  const CatalogRoute();
}
