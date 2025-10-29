
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/repoImpl/CartRepositoryImpl.dart';

final cartListProvider = FutureProvider.autoDispose((ref) {
  final cartRepository = ref.watch(cartRepositoryProvider);
  return cartRepository.getAllCartMeals();
});