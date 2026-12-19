// favorites_viewmodel.dart
import 'package:flutter/material.dart';

import '../data/database.dart';

class FavoritesViewModel extends ChangeNotifier {
  final AppDatabase database;

  FavoritesViewModel(this.database);

  Stream<List<FavoriteFood>> get favorites {
    return database.watchFavorites();
  }

  Future<void> removeFavorite(int id) async {
    await database.removeFavorite(id);
    notifyListeners();
  }
}
