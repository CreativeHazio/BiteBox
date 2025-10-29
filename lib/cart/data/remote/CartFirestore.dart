
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:first_app/core/model/Food.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final cartFirestoreProvider = Provider((ref) => CartFirestore());

class CartFirestore {

  final _firestore = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _mealsRef =>
      _firestore.collection('meals');

  Query<Map<String, dynamic>> _cartItemsRef() {
    return _mealsRef.where('countAddedToCart', isGreaterThanOrEqualTo: 1);
  }

  Future<void> addToCart(Food food, int count) {
    return _mealsRef.doc(food.id).update({
      'countAddedToCart': count,
    });
  }

  Future<void> removeFromCart(Food food) {
    return _mealsRef.doc(food.id).update({
      'countAddedToCart': 0,
    });
  }

  Future<List<Food>> getAllCartMeals() async {
    final snapshot = await _cartItemsRef().get();
    return snapshot.docs.map((doc){
      return Food.fromMap(doc.data());
    }).toList();
  }

}