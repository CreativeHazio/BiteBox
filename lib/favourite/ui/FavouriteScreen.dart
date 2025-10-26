import 'package:first_app/core/ui/FoodCard/FoodCard.dart';
import 'package:first_app/favourite/data/mapper/FavouriteFoodMapper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'FavouriteScreenProvider.dart';

class FavouriteScreen extends ConsumerWidget {
  const FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref.watch(favouriteNotifierProvider).when(
        data: (data) {
          if (data.isEmpty) {
            return Center(
              child: Text("No favourites"),
            );
          }
          return ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, index) {
                final food = data[index];
                return FoodCard(
                    food: food.toFood(),
                    navigateToFoodDetail: (){},
                    addToCart: () {},
                    addToFavorites: () {},
                    ref: ref);
              }
          );
        }, error: (error, stackTrace) {
      return Center(
        child: Text("Error loading screen"),
      );
    }, loading: () {
      return Center(
        child: CircularProgressIndicator(),
      );
    });
  }

}