import 'dart:ffi';
import 'package:first_app/favourite/data/local/FavouritesDao.dart';
import 'package:first_app/favourite/data/mapper/FavouriteFoodMapper.dart';
import 'package:first_app/favourite/data/remote/FavouritesFirestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/model/Food.dart';
import '../../model/FavouriteFood.dart';

final favouritesRepositoryProvider = Provider((ref) {
  final favouritesDao = ref.watch(favouriteDaoProvider);
  final favouritesFirestore = ref.watch(favouriteFirestoreProvider);

  return FavouritesRepository(
    favouritesDao: favouritesDao,
    favouritesFirestore: favouritesFirestore,
  );
});

class FavouritesRepository {
  final FavouritesDao favouritesDao;
  final FavouritesFirestore favouritesFirestore;

  const FavouritesRepository({
    required this.favouritesDao,
    required this.favouritesFirestore,
  });

  Future<void> toggleFavorite(Food food, bool isFavorite) async {
    if (isFavorite) {
      await favouritesDao.insertFavorite(food);
      try {
        await favouritesFirestore.addToFavorites(food);
      } catch (_) {}
    } else {
      await favouritesDao.removeFavorite(food.id);
      try {
        await favouritesFirestore.removeFromFavorites(food.id);
      } catch (_) {}
    }
  }

  Future<List<FavouriteFood>> getFavorites() async {
    final localFavorites = await favouritesDao.getAllFavorites();
    try {
      final remoteFavorites = await favouritesFirestore.getFavorites();
      await favouritesDao.replaceAll(remoteFavorites);
      return remoteFavorites.map((food) => food.toFavouriteFood).toList();
    } catch (_) {
      return localFavorites;
    }
  }
}
