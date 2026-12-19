// main.dart
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:food_catalog/catalog_viewmodel.dart';
import 'package:food_catalog/database.dart';
import 'package:food_catalog/favorites_viewmodel.dart';
import 'package:food_catalog/navigation_config.dart';
import 'package:food_catalog/settings_viewmodel.dart';
import 'package:provider/provider.dart';

import 'data/database.dart';
import 'navigation/navigation_config.dart';
import 'viewmodels/catalog_viewmodel.dart';
import 'viewmodels/favorites_viewmodel.dart';
import 'viewmodels/settings_viewmodel.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final database = AppDatabase();

  final settings = SettingsViewModel();

  await settings.loadSettings();

  runApp(
    MultiProvider(
      providers: [
        Provider<AppDatabase>.value(
          value: database,
        ),
        ChangeNotifierProvider(
          create: (_) => CatalogViewModel(database),
        ),
        ChangeNotifierProvider(
          create: (_) => FavoritesViewModel(database),
        ),
        ChangeNotifierProvider.value(
          value: settings,
        ),
      ],
      child: const FoodCatalogApp(),
    ),
  );
}

class FoodCatalogApp extends StatefulWidget {
  const FoodCatalogApp({super.key});

  @override
  State<FoodCatalogApp> createState() => _FoodCatalogAppState();
}

class _FoodCatalogAppState extends State<FoodCatalogApp> {
  final AppRouter appRouter = AppRouter();

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsViewModel>();

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Каталог блюд',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepOrange,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepOrange,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      themeMode: settings.isDarkTheme ? ThemeMode.dark : ThemeMode.light,
      routerConfig: appRouter.config(),
    );
  }
}
