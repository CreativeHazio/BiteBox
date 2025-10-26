
import 'dart:async';

import 'package:first_app/favourite/model/FavouriteFood.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/repository/FavoriteRepository.dart';

final favouriteNotifierProvider = AsyncNotifierProvider<FavouriteScreenNotifier, List<FavouriteFood>>(
  FavouriteScreenNotifier.new,
);

class FavouriteScreenNotifier extends AsyncNotifier<List<FavouriteFood>> {
  @override
  FutureOr<List<FavouriteFood>> build() {
    return ref.read(favouriteRepositoryProvider).getAllFavourites();
  }

  void removeFromFavourite() {

  }

}