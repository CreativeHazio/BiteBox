
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:first_app/favourite/model/FavouriteFood.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/model/Food.dart';

final favouriteFirestoreProvider = Provider((ref) {
  return FavouritesFirestore();
});

class FavouritesFirestore {

  final _firestore = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _mealsRef =>
      _firestore.collection('meals');

  Query<Map<String, dynamic>> _favoritesRef() {
    return _mealsRef.where('isFavorite', isEqualTo: true);
  }

  Future<void> addToFavorites(Food food) async {
    await _mealsRef.doc(food.id).update({
      'isFavorite': true,
    });
  }

  Future<void> removeFromFavorites(String foodId) async {
    await _mealsRef.doc(foodId).update({
      'isFavorite': false,
    });
  }

  Future<List<Food>> getFavorites() async {
    final snapshot = await _favoritesRef().get();
    return snapshot.docs.map((doc){
      return Food.fromMap(doc.data());
    }).toList();
  }

  Future<bool> isFavorite(String foodId) async {
    final doc = await _mealsRef.doc(foodId).get();
    if (!doc.exists) return false;
    final data = doc.data();
    return data?['isFavorite'] == true;
  }

}