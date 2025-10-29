import 'dart:convert';

import '../../core/model/Food.dart';
import '../../home/model/FoodCategory.dart';

class FavouriteFood {
  final String id;
  final String name;
  final String subtitle;
  final String image;
  final String basePrice;
  final String calories;
  final String timeToCook;
  final FoodCategory? category;
  final int countAddedToCart;
  final bool isFavorite;

  final FoodRating? rating;
  final List<FoodSize>? sizes;
  final List<FoodExtraIngredients>? extraIngredients;

  const FavouriteFood({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.image,
    required this.basePrice,
    required this.calories,
    required this.timeToCook,
    this.category,
    required this.countAddedToCart,
    required this.isFavorite,
    this.rating,
    this.sizes,
    this.extraIngredients,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': this.id,
      'name': this.name,
      'subtitle': this.subtitle,
      'image': this.image,
      'basePrice': this.basePrice,
      'calories': this.calories,
      'timeToCook': this.timeToCook,
      'category': this.category!.name,
      'countAddedToCart': this.countAddedToCart,
      'isFavorite': this.isFavorite ? 0 : 1,
      'rating': rating != null ? jsonEncode(rating!.toMap()) : null,
      'sizes': sizes != null
          ? jsonEncode(sizes!.map((s) => s.toMap()).toList())
          : null,
      'extraIngredients': extraIngredients != null
          ? jsonEncode(extraIngredients!.map((e) => e.toMap()).toList())
          : null,
    };
  }

  factory FavouriteFood.fromMap(Map<String, dynamic> map) {
    return FavouriteFood(
      id: map['id'] as String,
      name: map['name'] as String,
      subtitle: map['subtitle'] as String,
      image: map['image'] as String,
      basePrice: map['basePrice'] as String,
      calories: map['calories'] as String,
      timeToCook: map['timeToCook'] as String,
      category: FoodCategory.values.firstWhere(
        (cat) => cat.name == map['category'],
      ),
      countAddedToCart: map['countAddedToCart'] as int,
      isFavorite: map['isFavorite'] as int == 0 ? true : false,
      rating: map['rating'] != null
          ? FoodRating.fromMap(jsonDecode(map['rating']))
          : null,
      sizes: map['sizes'] != null
          ? List<FoodSize>.from(
              (jsonDecode(map['sizes']) as List).map(
                (x) => FoodSize.fromMap(x),
              ),
            )
          : [],
      extraIngredients: map['extraIngredients'] != null
          ? List<FoodExtraIngredients>.from(
              (jsonDecode(map['extraIngredients']) as List).map(
                (x) => FoodExtraIngredients.fromMap(x),
              ),
            )
          : [],
    );
  }
}
