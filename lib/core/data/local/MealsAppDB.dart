import 'package:first_app/core/Constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sqflite/sqflite.dart' as sql;
import 'package:sqflite/sqlite_api.dart';
import 'package:path/path.dart' as path;

final mealsAppFavouriteDB = Provider<Future<Database>>((ref) async {
  final dbPath = await sql.getDatabasesPath();
  return sql.openDatabase(
    path.join(dbPath, Constants.favouriteTableName),
    onCreate: (db, version) {
      return db.execute('''
          CREATE TABLE favourites (
            id TEXT PRIMARY KEY,
            name TEXT NOT NULL,
            image TEXT,
            base_price TEXT,
            calories TEXT,
            time_to_cook TEXT,
            count_added_to_cart INTEGER DEFAULT 0,
            is_favorite INTEGER NOT NULL CHECK (is_favorite IN (0, 1))
          )
      ''');
    },
    version: 1,
  );
});

final mealsAppCartDB = Provider<Future<Database>>((ref) async {
  final dbPath = await sql.getDatabasesPath();
  return sql.openDatabase(
    path.join(dbPath, Constants.favouriteTableName),
    onCreate: (db, version) {
      return db.execute('''
          CREATE TABLE cart (
            id TEXT PRIMARY KEY,
            name TEXT NOT NULL,
            subtitle TEXT NOT NULL,
            image TEXT,
            base_price TEXT,
            count_added_to_cart INTEGER DEFAULT 0,
          )
      ''');
    },
    version: 1,
  );
});
