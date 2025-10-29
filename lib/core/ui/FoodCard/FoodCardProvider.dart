import 'dart:async';

import 'package:first_app/cart/domain/repoImpl/CartRepositoryImpl.dart';
import 'package:first_app/core/data/remote/MealsFirestoreData.dart';
import 'package:first_app/core/dummyData/FoodDD.dart';
import 'package:first_app/core/model/Food.dart';
import 'package:first_app/favourite/data/repository/FavoriteRepository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final foodCardProvider = NotifierProvider.family
    .autoDispose<FoodCardProvider, FoodCardUiState, String>(
      FoodCardProvider.new,
    );

class FoodCardUiState {
  final bool isFavorite;
  final int amountAddedToCart;

  const FoodCardUiState({this.isFavorite = false, this.amountAddedToCart = 0});

  FoodCardUiState copyWith({bool? isFavorite, int? amountAddedToCart}) {
    return FoodCardUiState(
      isFavorite: isFavorite ?? this.isFavorite,
      amountAddedToCart: amountAddedToCart ?? this.amountAddedToCart,
    );
  }
}

class FoodCardProvider extends Notifier<FoodCardUiState> {
  FoodCardProvider(this.foodId);

  final String foodId;

  @override
  FoodCardUiState build() {
    final meals = ref.watch(firestoreMealsProvider);

    return meals.when(
      data: (data) {
        final foods = data.docs
            .map((snapshot) => Food.fromMap(snapshot.data()))
            .toList();

        final food = foods.firstWhere((f) => f.id == foodId);

        return FoodCardUiState(
          isFavorite: food.isFavorite,
          amountAddedToCart: food.countAddedToCart,
        );
      },
      error: (e, _) => const FoodCardUiState(),
      loading: () => const FoodCardUiState(),
    );
  }

  void addToCart(Food food) async {
    state = state.copyWith(
      amountAddedToCart: state.amountAddedToCart + 1,
    );

    final cartRepo = ref.watch(cartRepositoryProvider);
    await cartRepo.addMealToCart(food, state.amountAddedToCart, null, null);
  }

  void toggleFavorite(Food food) async {
    final updated = !(state.isFavorite);
    state = state.copyWith(isFavorite: updated);

    // Update in favourites
    final favouritesRepo = ref.read(favouritesRepositoryProvider);
    await favouritesRepo.toggleFavorite(food, state.isFavorite);
  }
}
