import 'package:first_app/core/dummyData/FoodDD.dart';
import 'package:first_app/core/model/Food.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final foodCardProvider = NotifierProvider.family.autoDispose<FoodCardProvider, FoodCardUiState, String>(
    FoodCardProvider.new
);

final foodListProvider = StateProvider<List<Food>>((ref) => foodDD);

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
    final foods = ref.watch(foodListProvider);
    return FoodCardUiState(
      isFavorite: foods.firstWhere((food) => food.id == foodId).isFavorite,
      amountAddedToCart: foods.firstWhere((food) => food.id == foodId).countAddedToCart,
    );
  }

  void addToCart() {
    final updated = state.copyWith(amountAddedToCart: state.amountAddedToCart + 1);
    final foods = ref.read(foodListProvider);
    ref.read(foodListProvider.notifier).state = [
      for (final f in foods) if (f.id == foodId) f.copyWith(countAddedToCart: f.countAddedToCart + 1) else f
    ];
    state = updated;
  }

  void toggleFavorite() {
    final updated = state.copyWith(isFavorite: !state.isFavorite);
    final foods = ref.read(foodListProvider);
    ref.read(foodListProvider.notifier).state = [
      for (final f in foods) if (f.id == foodId) f.copyWith(isFavorite: !f.isFavorite) else f
    ];
    state = updated;
  }
}
