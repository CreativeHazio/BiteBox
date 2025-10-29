
import 'package:first_app/cart/data/local/CartDao.dart';
import 'package:first_app/cart/data/remote/CartFirestore.dart';
import 'package:first_app/cart/data/repository/CartRepository.dart';
import 'package:first_app/cart/domain/model/MealCartItem.dart';
import 'package:first_app/core/model/Food.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final cartRepositoryProvider = Provider<CartRepository>((ref) {
  final cartDao = ref.watch(cartDaoProvider);
  final cartFirestore = ref.watch(cartFirestoreProvider);
  return CartRepositoryImpl(cartDao: cartDao, cartFirestore: cartFirestore);
});

class CartRepositoryImpl implements CartRepository {

  final CartFirestore cartFirestore;
  final CartDao cartDao;

  CartRepositoryImpl({required this.cartFirestore, required this.cartDao});

  @override
  Future<void> addMealToCart(Food food, int count, int? selectedSizeIndex, List<int>? selectedExtraIngredientsIndex) async {
    cartDao.addToCart(food, count, selectedSizeIndex ?? 1, selectedExtraIngredientsIndex ?? []);
    try{
      await cartFirestore.addToCart(food, count);
    } catch(_){}
  }

  @override
  Future<void> removeMealFromCart(Food food) async {

  }

  @override
  Future<List<MealCartItem>> getAllCartMeals() async {
    return [];
  }

}