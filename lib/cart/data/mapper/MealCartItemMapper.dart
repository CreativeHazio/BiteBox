import 'package:first_app/cart/domain/model/MealCartItem.dart';
import 'package:first_app/core/model/Food.dart';

extension MealCartItemMapper on MealCartItem {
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
  MealCartItem get toMealCartItem {
    return MealCartItem(
      id: id,
      name: name,
      subtitle: subtitle,
      image: image,
      basePrice: basePrice,
      calories: calories,
      timeToCook: timeToCook,
      countAddedToCart: countAddedToCart,
      isFavorite: isFavorite,
      category: category,
      rating: rating,
      sizes: sizes,
      extraIngredients: extraIngredients,
      selectedSizeIndex: 1,
      selectedExtraIngredientsIndex: [],
    );
  }
}

//TODO: Save cart items periodically even before add cart is pressed
