import 'package:first_app/favourite/model/FavouriteFood.dart';
import 'package:first_app/home/model/FoodCategory.dart';
import '../../../core/model/Food.dart';

extension FavouritefoodMapper on FavouriteFood {
  Food toFood() {
    return Food(
      id: id,
      name: name,
      subtitle: '', // no subtitle in FavouriteFood
      image: image,
      basePrice: basePrice,
      calories: calories,
      timeToCook: timeToCook,
      category: null, // or any default you prefer
      countAddedToCart: countAddedToCart,
      isFavorite: isFavorite,
      rating: null, // no rating in FavouriteFood
      sizes: const [], // empty by default
      extraIngredients: const [], // empty by default
    );
  }
}