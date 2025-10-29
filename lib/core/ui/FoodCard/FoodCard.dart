import 'package:first_app/core/model/Food.dart';
import 'package:first_app/styles/Colors.dart';
import 'package:first_app/styles/Styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:transparent_image/transparent_image.dart';

import 'FoodCardProvider.dart';

Widget FoodCard({
  required Food food,
  required Function() navigateToFoodDetail,
  required Function() addToCart,
  required Function() addToFavorites,
  required WidgetRef ref,
}) {
  final uiState = ref.watch(foodCardProvider(food.id));
  final notifier = ref.watch(foodCardProvider(food.id).notifier);

  return SizedBox(
    child: ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Stack(
        children: [
          Positioned.fill(
            child: Hero(
              tag: food.id,
              child: CachedNetworkImage(
                height: 400,
                fit: BoxFit.cover,
                placeholder: (ctx, url) => Image.memory(kTransparentImage),
                errorWidget: (ctx, url, error) => Icon(Icons.error),
                imageUrl: food.image,
              ),
            ),
          ),
          Positioned.fill(
            child: Container(color: Colors.black.withValues(alpha: 0.4)),
          ),
          Positioned.fill(
            child: Material(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(16),
              child: InkWell(
                onTap: navigateToFoodDetail,
                splashColor: Colors.white.withValues(alpha: 0.2),
                highlightColor: Colors.transparent,
              ),
            ),
          ),

          Align(
            alignment: Alignment.topLeft,
            child: Padding(
              padding: EdgeInsets.only(left: 10, top: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    food.name,
                    style: kTitleMediumStyle.copyWith(
                      color: MealsAppColor.white,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    food.basePrice,
                    style: kTitleMediumStyle.copyWith(
                      color: MealsAppColor.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomLeft,
            child: Padding(
              padding: EdgeInsets.only(left: 10, bottom: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Icon(Icons.incomplete_circle, color: Colors.redAccent),
                      SizedBox(width: 5),
                      Text(
                        food.calories,
                        style: kTitleMediumStyle.copyWith(
                          color: MealsAppColor.white,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Icon(Icons.access_time, color: Colors.redAccent),
                      SizedBox(width: 5),
                      Text(
                        food.timeToCook,
                        style: kTitleMediumStyle.copyWith(
                          color: MealsAppColor.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomRight,
            child: Padding(
              padding: EdgeInsets.only(right: 10, bottom: 10),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                spacing: 10,
                children: [
                  SizedBox(
                    width: 26,
                    height: 26,
                    child: IconButton(
                      onPressed: () {
                        notifier.toggleFavorite(food);
                        addToFavorites();
                      },
                      style: IconButton.styleFrom(
                        padding: EdgeInsets.zero,
                        iconSize: 16,
                        backgroundColor: Colors.redAccent,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      icon: Icon(
                        uiState.isFavorite
                            ? Icons.favorite
                            : Icons.favorite_border,
                      ),
                    ),
                  ),
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      SizedBox(
                        width: 26,
                        height: 26,
                        child: IconButton(
                          onPressed: () {
                            notifier.addToCart(food);
                          },
                          style: IconButton.styleFrom(
                            padding: EdgeInsets.zero,
                            iconSize: 16,
                            backgroundColor: Colors.redAccent,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          icon: Icon(Icons.shopping_cart_outlined),
                        ),
                      ),
                      if (uiState.amountAddedToCart != 0)
                        Positioned(
                          right: -4,
                          top: -8,
                          child: Container(
                            padding: EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              uiState.amountAddedToCart.toString(),
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 8,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
