// catalog_viewmodel.dart
import 'package:flutter/material.dart';

import '../data/database.dart';
import '../models/food.dart';

class CatalogViewModel extends ChangeNotifier {
  final AppDatabase database;

  CatalogViewModel(this.database);

  List<Food> get foods => foodList;

  Future<void> addToFavorites(Food food) async {
    await database.addFavorite(
      id: food.id,
      name: food.name,
      price: food.price,
      image: food.image,
    );

    notifyListeners();
  }
}
