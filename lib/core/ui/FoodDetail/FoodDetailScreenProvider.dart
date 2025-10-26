import 'package:flutter_riverpod/flutter_riverpod.dart';

final foodDetailScreenProvider = NotifierProvider.autoDispose
    .family<FoodDetailScreenProvider, FoodDetailUiState, String>(
      FoodDetailScreenProvider.new,
    );

class FoodDetailUiState {
  final int selectedFoodSizeIndex;
  final List<int> selectedFoodExtraIngredientsIndexList;

  FoodDetailUiState({
    this.selectedFoodSizeIndex = 1,
    this.selectedFoodExtraIngredientsIndexList = const [],
  });

  FoodDetailUiState copyWith({
    int? selectedFoodSizeIndex,
    List<int>? selectedFoodExtraIngredientsIndexList,
  }) {
    return FoodDetailUiState(
      selectedFoodSizeIndex:
          selectedFoodSizeIndex ?? this.selectedFoodSizeIndex,
      selectedFoodExtraIngredientsIndexList:
          selectedFoodExtraIngredientsIndexList ??
          this.selectedFoodExtraIngredientsIndexList,
    );
  }
}

class FoodDetailScreenProvider extends Notifier<FoodDetailUiState> {
  FoodDetailScreenProvider(this.foodId);

  final String foodId;

  @override
  FoodDetailUiState build() {
    return FoodDetailUiState();
  }

  void selectFoodSize(int index) {
    state = state.copyWith(selectedFoodSizeIndex: index);
  }

  void toggleExtraIngredient(int index) {
    final currentList = state.selectedFoodExtraIngredientsIndexList;
    final newList = currentList.contains(index)
        ? currentList.where((e) => e != index).toList() // remove
        : [...currentList, index]; // add

    state = state.copyWith(
      selectedFoodExtraIngredientsIndexList: newList,
    );
  }
  
  void addToFavourite() {

  }

  void addToCart() {

  }
}
