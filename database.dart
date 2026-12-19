// database.dart
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'database.g.dart';

class FavoriteFoods extends Table {
  IntColumn get id => integer()();

  TextColumn get name => text()();

  RealColumn get price => real()();

  TextColumn get image => text()();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [FavoriteFoods])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  Future<List<FavoriteFood>> getFavorites() {
    return select(favoriteFoods).get();
  }

  Stream<List<FavoriteFood>> watchFavorites() {
    return select(favoriteFoods).watch();
  }

  Future<void> addFavorite({
    required int id,
    required String name,
    required double price,
    required String image,
  }) async {
    await into(favoriteFoods).insertOnConflictUpdate(
      FavoriteFoodsCompanion.insert(
        id: id,
        name: name,
        price: price,
        image: image,
      ),
    );
  }

  Future<void> removeFavorite(int id) async {
    await (delete(favoriteFoods)..where((table) => table.id.equals(id))).go();
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final directory = await getApplicationDocumentsDirectory();

    final file = File(
      p.join(directory.path, 'food_database.sqlite'),
    );

    return NativeDatabase.createInBackground(file);
  });
}
