class FavouriteFood {
  final String id;
  final String name;
  final String image;
  final String basePrice;
  final String calories;
  final String timeToCook;
  final int countAddedToCart;
  final bool isFavorite;

  const FavouriteFood({
    required this.id,
    required this.name,
    required this.image,
    required this.basePrice,
    required this.calories,
    required this.timeToCook,
    required this.countAddedToCart,
    required this.isFavorite,
  });
}
