import 'dart:convert';

import '../../../core/model/Food.dart';
import '../../../home/model/FoodCategory.dart';

class MealCartItem {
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

  final int selectedSizeIndex;
  final List<int>? selectedExtraIngredientsIndex;

  const MealCartItem({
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
    required this.selectedSizeIndex,
    required this.selectedExtraIngredientsIndex,
    this.rating,
    this.sizes,
    this.extraIngredients,
  });

  MealCartItem copyWith({
    String? id,
    String? name,
    String? subtitle,
    String? image,
    String? basePrice,
    int? count,
    String? calories,
    String? timeToCook,
    FoodCategory? category,
    int? countAddedToCart,
    bool? isFavorite,
    int? selectedSizeIndex,
    List<int>? selectedExtraIngredientsIndex,
    FoodRating? rating,
    List<FoodSize>? sizes,
    List<FoodExtraIngredients>? extraIngredients,
  }) {
    return MealCartItem(
      id: id ?? this.id,
      name: name ?? this.name,
      subtitle: subtitle ?? this.subtitle,
      image: image ?? this.image,
      basePrice: basePrice ?? this.basePrice,
      calories: calories ?? this.calories,
      timeToCook: timeToCook ?? this.timeToCook,
      category: category ?? this.category,
      countAddedToCart: countAddedToCart ?? this.countAddedToCart,
      isFavorite: isFavorite ?? this.isFavorite,
      selectedSizeIndex: selectedSizeIndex ?? this.selectedSizeIndex,
      selectedExtraIngredientsIndex:
          selectedExtraIngredientsIndex ?? this.selectedExtraIngredientsIndex,
      rating: rating ?? this.rating,
      sizes: sizes ?? this.sizes,
      extraIngredients: extraIngredients ?? this.extraIngredients,
    );
  }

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
      'selectedSizeIndex': this.selectedSizeIndex,
      'selectedExtraIngredientsIndex':
          this.selectedExtraIngredientsIndex != null
          ? jsonEncode(selectedExtraIngredientsIndex)
          : null,
      'rating': rating != null ? jsonEncode(rating!.toMap()) : null,
      'sizes': sizes != null
          ? jsonEncode(sizes!.map((s) => s.toMap()).toList())
          : null,
      'extraIngredients': extraIngredients != null
          ? jsonEncode(extraIngredients!.map((e) => e.toMap()).toList())
          : null,
    };
  }

  factory MealCartItem.fromMap(Map<String, dynamic> map) {
    return MealCartItem(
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
      isFavorite: map['isFavorite'] as bool,
      selectedSizeIndex: map['selectedSizeIndex'] as int,
      selectedExtraIngredientsIndex: map['selectedExtraIngredientsIndex'] != null
          ? List<int>.from(
          (jsonDecode(map['selectedExtraIngredientsIndex']) as List<int>)
      ) : [],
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
