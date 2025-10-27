import 'package:first_app/favourite/model/FavouriteFood.dart';
import '../../../core/model/Food.dart';

extension FavouritefoodMapper on FavouriteFood {
  Food get toFood {
    return Food(
      id: id,
      name: name,
      subtitle: subtitle,
      image: image,
      basePrice: basePrice,
      calories: calories,
      timeToCook: timeToCook,
      category: category,
      countAddedToCart: countAddedToCart,
      isFavorite: isFavorite,
      rating: rating,
      sizes: sizes,
      extraIngredients: extraIngredients,
    );
  }
}

extension FoodMapper on Food {
  FavouriteFood get toFavouriteFood {
    return FavouriteFood(
      id: id,
      name: name,
      subtitle: subtitle,
      image: image,
      basePrice: basePrice,
      calories: calories,
      timeToCook: timeToCook,
      category: category,
      countAddedToCart: countAddedToCart,
      isFavorite: isFavorite,
      rating: rating,
      sizes: sizes,
      extraIngredients: extraIngredients,
    );
  }
}