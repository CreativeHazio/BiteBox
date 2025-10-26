import 'package:first_app/core/data/remote/MealsFirestoreData.dart';
import 'package:first_app/home/model/FoodCategory.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../../core/model/Food.dart';

final homeScreenProvider = NotifierProvider<HomeScreenProvider, HomeUiState>(
  HomeScreenProvider.new,
);

class HomeUiState {
  final bool isLoading;
  final List<FoodCategory> foodCategories;
  final List<Food> foods;

  const HomeUiState({
    required this.isLoading,
    required this.foodCategories,
    required this.foods,
  });

  HomeUiState copyWith({
    bool? isLoading,
    List<FoodCategory>? foodCategories,
    List<Food>? foods,
  }) {
    return HomeUiState(
      isLoading: isLoading ?? this.isLoading,
      foodCategories: foodCategories ?? this.foodCategories,
      foods: foods ?? this.foods,
    );
  }
}

class HomeScreenProvider extends Notifier<HomeUiState> {
  @override
  HomeUiState build() {
    return HomeUiState(isLoading: false, foodCategories: const [], foods: []);
  }

  void loadHomeScreen() {

  }
}
