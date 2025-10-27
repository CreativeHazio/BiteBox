
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final firestoreMealsProvider = StreamProvider.autoDispose((ref) {
  final firestore = FirebaseFirestore.instance;
  return firestore.collection("meals").snapshots();
});

final firestoreMealsCategoryProvider = FutureProvider.autoDispose((ref) {
  final firestore = FirebaseFirestore.instance;
  return firestore.collection("mealsCategory").get();
});