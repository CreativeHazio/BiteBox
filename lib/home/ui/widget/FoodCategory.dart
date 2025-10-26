import 'package:first_app/styles/Colors.dart';
import 'package:first_app/styles/Styles.dart';
import 'package:flutter/material.dart';
import '../../model/FoodCategory.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:transparent_image/transparent_image.dart';

Widget FoodCategoryItem({required FoodCategoryModel category}) {
  return Container(
    width: 83,
    height: 88,
    margin: EdgeInsets.only(right: 10),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Stack(
        children: [
          Positioned.fill(
            child: CachedNetworkImage(
              height: 400,
              fit: BoxFit.cover,
              placeholder: (ctx, url) => Image.memory(kTransparentImage),
              errorWidget: (ctx, url, error) => Icon(Icons.error),
              imageUrl: category.image,
            ),
          ),
          Positioned.fill(
            child: Container(color: Colors.black.withValues(alpha: 0.4)),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: EdgeInsets.all(8),
              child: Text(
                category.category.name[0].toUpperCase() + category.category.name.substring(1),
                style: kTitleMediumStyle.copyWith(color: MealsAppColor.white)
              ),
            ),
          ),
        ],
      ),
    ),
  );
}