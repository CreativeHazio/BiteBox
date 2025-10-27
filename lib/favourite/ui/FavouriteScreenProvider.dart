
import 'dart:async';

import 'package:first_app/favourite/model/FavouriteFood.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/repository/FavoriteRepository.dart';

final favouritesListProvider = FutureProvider.autoDispose<List<FavouriteFood>>((ref) async {
  final repo = ref.read(favouritesRepositoryProvider);
  return repo.getFavorites();
});