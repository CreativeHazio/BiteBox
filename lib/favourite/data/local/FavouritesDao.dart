import 'package:first_app/favourite/data/mapper/FavouriteFoodMapper.dart';
import 'package:first_app/favourite/model/FavouriteFood.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as path;
import 'package:sqflite/sqflite.dart' as sql;
import 'package:sqflite/sqlite_api.dart';

import '../../../core/Constants.dart';
import '../../../core/model/Food.dart';

final favouriteDaoProvider = Provider.autoDispose((ref) {
  return FavouritesDao();
});

class FavouritesDao {
  static Future<Database> _openDB() async {
    final dbPath = await sql.getDatabasesPath();
    return sql.openDatabase(
      path.join(dbPath, Constants.databaseName),
      onCreate: (db, version) {
        return db.execute('''
              CREATE TABLE ${Constants.favouriteTableName} (
              id TEXT PRIMARY KEY, 
              name TEXT NOT NULL, 
              subtitle TEXT, 
              image TEXT,
              basePrice TEXT,
              calories TEXT,
              timeToCook TEXT,
              category TEXT,
              countAddedToCart INTEGER DEFAULT 0,
              isFavorite INTEGER NOT NULL CHECK (isFavorite IN (0, 1)),
              rating TEXT,
              sizes TEXT,
              extraIngredients TEXT)
        ''');
      },
      version: 1,
    );
  }

  Future<void> insertFavorite(Food food) async {
    final db = await _openDB();
    final favouriteFood = food.toFavouriteFood;
    await db.insert(
      Constants.favouriteTableName,
      favouriteFood.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> removeFavorite(String id) async {
    final db = await _openDB();
    await db.delete(
      Constants.favouriteTableName,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<List<FavouriteFood>> getAllFavorites() async {
    final db = await _openDB();
    final foodMapDB = await db.query(Constants.favouriteTableName);
    return foodMapDB.map((map) => FavouriteFood.fromMap(map)).toList();
  }

  Future<bool> isFavorite(String id) async {
    final db = await _openDB();
    final result = await db.query(
      Constants.favouriteTableName,
      where: 'id = ?',
      whereArgs: [id],
    );
    return result.isNotEmpty;
  }

  Future<void> replaceAll(List<Food> foods) async {
    final db = await _openDB();
    await db.transaction((txn) async {
      await txn.delete(Constants.favouriteTableName);
      for (var food in foods) {
        final favouriteFood = food.toFavouriteFood;
        await txn.insert(
          Constants.favouriteTableName,
          favouriteFood.toMap(),
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }
    });
  }
}
