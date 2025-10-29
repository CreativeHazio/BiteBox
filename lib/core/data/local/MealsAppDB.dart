import 'package:first_app/core/Constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sqflite/sqflite.dart' as sql;
import 'package:sqflite/sqlite_api.dart';
import 'package:path/path.dart' as path;

final mealsAppCartDB = Provider<Future<Database>>((ref) async {
  final dbPath = await sql.getDatabasesPath();
  return sql.openDatabase(
    path.join(dbPath, Constants.databaseName),
    onCreate: (db, version) async {
      await db.execute('''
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

      await db.execute('''
              CREATE TABLE ${Constants.cartTableName} (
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
              extraIngredients TEXT,
              selectedSizeIndex INTEGER,
              selectedExtraIngredientsIndex TEXT
              )
        ''');
    },
    version: 1,
  );
});
