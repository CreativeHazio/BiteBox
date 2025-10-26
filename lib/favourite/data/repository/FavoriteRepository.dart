import 'dart:ffi';

import 'package:first_app/core/Constants.dart';
import 'package:first_app/favourite/model/FavouriteFood.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/data/local/MealsAppDB.dart';

final favouriteRepositoryProvider = Provider(
  (ref) => FavouriteRepository(ref: ref),
);

class FavouriteRepository {
  final Ref ref;

  const FavouriteRepository({required this.ref});

  Future<List<FavouriteFood>> getAllFavourites() async {
    final favouritesDB = await ref.watch(mealsAppFavouriteDB);
    final data = await favouritesDB.query(Constants.favouriteTableName);

    final favouritesList = data.map(
      (row) => FavouriteFood(
        id: row['id'] as String,
        name: row['name'] as String,
        image: row['image'] as String,
        basePrice: row['base_price'] as String,
        calories: row['calories'] as String,
        timeToCook: row['time_to_cook'] as String,
        countAddedToCart: row['count_added_to_cart'] as int,
        isFavorite: row['isFavorite'] as bool,
      ),
    ).toList();

    return favouritesList;
  }
}
