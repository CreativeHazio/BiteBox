
enum FoodCategory {
  meat,
  fastFood,
  coffee,
  cookies,
  iceCream,
  frieds,
  specials
}

class FoodCategoryModel {
  final FoodCategory category;
  final String image;

  FoodCategoryModel({
    required this.category,
    required this.image,
  });

  factory FoodCategoryModel.fromFirestore(Map<String, dynamic> data) {
    return FoodCategoryModel(
      category: FoodCategory.values.firstWhere(
            (e) => e.name == data['name'],
        orElse: () => FoodCategory.specials, // fallback if not found
      ),
      image: data['image'],
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': category.name, // store enum as string
      'image': image,
    };
  }
}