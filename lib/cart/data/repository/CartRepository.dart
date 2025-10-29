import 'package:first_app/cart/domain/model/MealCartItem.dart';
import 'package:first_app/core/model/Food.dart';

abstract class CartRepository {
  Future<void> addMealToCart(Food food, int count, int? selectedSizeIndex, List<int>? selectedExtraIngredientsIndex);
  Future<void> removeMealFromCart(Food food);
  Future<List<MealCartItem>> getAllCartMeals();
}