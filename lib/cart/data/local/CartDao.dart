import 'package:first_app/cart/data/mapper/MealCartItemMapper.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as path;
import 'package:sqflite/sqflite.dart' as sql;
import 'package:sqflite/sqlite_api.dart';

import '../../../core/Constants.dart';
import '../../../core/data/local/MealsAppDB.dart';
import '../../../core/model/Food.dart';

final cartDaoProvider = Provider((ref) => CartDao(ref: ref));

class CartDao {

  final Ref ref;
  CartDao({required this.ref});

  Future<Database> _openDB() async {
    final db = ref.read(mealsAppCartDB);
    return db;
  }

  void addToCart(Food food, int count, int selectedSizeIndex, List<int> selectedExtraIngredientsIndex) async {
    final db = await _openDB();
    final mealCartFood = food.toMealCartItem;
    mealCartFood.copyWith(selectedSizeIndex: selectedSizeIndex, selectedExtraIngredientsIndex: selectedExtraIngredientsIndex);
    db.insert(Constants.cartTableName, mealCartFood.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  void removeFromCart() {

  }

  Future<List<Food>> getAllCartMeals() async {
    return [];
  }

  Future<void> replaceAll(List<Food> foods) async {
    final db = await _openDB();
    await db.transaction((txn) async {
      await txn.delete(Constants.cartTableName);
      for (var food in foods) {
        final mealCartItem = food.toMealCartItem;
        await txn.insert(
          Constants.cartTableName,
          mealCartItem.toMap(),
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }
    });
  }

}