import 'dart:ffi';

import 'package:first_app/home/model/FoodCategory.dart';

class Food {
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

  const Food({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.image,
    required this.basePrice,
    required this.calories,
    required this.timeToCook,
    required this.category,
    required this.countAddedToCart,
    required this.isFavorite,
    this.rating,
    this.sizes,
    this.extraIngredients,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Food &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          name == other.name &&
          subtitle == other.subtitle &&
          image == other.image &&
          basePrice == other.basePrice &&
          calories == other.calories &&
          timeToCook == other.timeToCook &&
          category == other.category &&
          countAddedToCart == other.countAddedToCart &&
          isFavorite == other.isFavorite &&
          rating == other.rating &&
          sizes == other.sizes &&
          extraIngredients == other.extraIngredients);

  @override
  int get hashCode =>
      id.hashCode ^
      name.hashCode ^
      subtitle.hashCode ^
      image.hashCode ^
      basePrice.hashCode ^
      calories.hashCode ^
      timeToCook.hashCode ^
      category.hashCode ^
      countAddedToCart.hashCode ^
      isFavorite.hashCode ^
      rating.hashCode ^
      sizes.hashCode ^
      extraIngredients.hashCode;

  @override
  String toString() {
    return 'Food{' +
        ' id: $id,' +
        ' name: $name,' +
        ' subtitle: $subtitle,' +
        ' image: $image,' +
        ' basePrice: $basePrice,' +
        ' calories: $calories,' +
        ' timeToCook: $timeToCook,' +
        ' category: $category,' +
        ' countAddedToCart: $countAddedToCart,' +
        ' isFavorite: $isFavorite,' +
        ' rating: $rating,' +
        ' sizes: $sizes,' +
        ' extraIngredients: $extraIngredients,' +
        '}';
  }

  Food copyWith({
    String? id,
    String? name,
    String? subtitle,
    String? image,
    String? basePrice,
    String? calories,
    String? timeToCook,
    FoodCategory? category,
    int? countAddedToCart,
    bool? isFavorite,
    FoodRating? rating,
    List<FoodSize>? sizes,
    List<FoodExtraIngredients>? extraIngredients,
  }) {
    return Food(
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
      'category': this.category?.name,
      'countAddedToCart': this.countAddedToCart,
      'isFavorite': this.isFavorite,
      'rating': this.rating?.toMap(),
      'sizes': this.sizes?.map((s) => s.toMap()).toList(),
      'extraIngredients': this.extraIngredients?.map((e) => e.toMap()).toList(),
    };
  }

  factory Food.fromMap(Map<String, dynamic> map) {
    return Food(
      id: map['id'] as String,
      name: map['name'] as String,
      subtitle: map['subtitle'] as String,
      image: map['image'] as String,
      basePrice: map['basePrice'] as String,
      calories: map['calories'] as String,
      timeToCook: map['timeToCook'] as String,
      category: FoodCategory.values.firstWhere((cat) => cat.name == map['category']),
      countAddedToCart: map['countAddedToCart'] as int,
      isFavorite: map['isFavorite'] as bool,
      rating: map['rating'] != null ? FoodRating.fromMap(map['rating']) : null,
      sizes: List<FoodSize>.from(
        (map['sizes'] as List).map((x) => FoodSize.fromMap(x)),
      ),
      extraIngredients: List<FoodExtraIngredients>.from(
        (map['extraIngredients'] as List).map((x) => FoodExtraIngredients.fromMap(x)),
      ),
    );
  }

}

class FoodRating {
  final String stars;
  final String comments;

  const FoodRating({this.stars = "", this.comments = ""});

  Map<String, dynamic> toMap() {
    return {
      'stars': this.stars,
      'comments': this.comments,
    };
  }

  factory FoodRating.fromMap(Map<String, dynamic> map) {
    return FoodRating(
      stars: map['stars'] as String,
      comments: map['comments'] as String,
    );
  }}

class FoodSize {
  final String size;
  final String amount;

  const FoodSize({this.size = "", this.amount = ""});

  Map<String, dynamic> toMap() {
    return {
      'size': this.size,
      'amount': this.amount,
    };
  }

  factory FoodSize.fromMap(Map<String, dynamic> map) {
    return FoodSize(
      size: map['size'] as String,
      amount: map['amount'] as String,
    );
  }
}

class FoodExtraIngredients {
  final String name;
  final String subtitle;
  final String image;
  final String price;

  const FoodExtraIngredients({
    required this.name,
    required this.subtitle,
    required this.image,
    required this.price,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': this.name,
      'subtitle': this.subtitle,
      'image': this.image,
      'price': this.price,
    };
  }

  factory FoodExtraIngredients.fromMap(Map<String, dynamic> map) {
    return FoodExtraIngredients(
      name: map['name'] as String,
      subtitle: map['subtitle'] as String,
      image: map['image'] as String,
      price: map['price'] as String,
    );
  }
}
