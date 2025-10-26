import 'package:first_app/styles/Colors.dart';
import 'package:first_app/styles/Styles.dart';
import 'package:flutter/material.dart';
import '../../model/FoodCategory.dart';

Widget FoodCategoryItem({required FoodCategory category}) {
  return Container(
    width: 83,
    height: 88,
    margin: EdgeInsets.only(right: 10),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(category.image, fit: BoxFit.cover),
          ),
          Positioned.fill(
            child: Container(color: Colors.black.withValues(alpha: 0.4)),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: EdgeInsets.all(8),
              child: Text(
                category.name[0].toUpperCase() + category.name.substring(1),
                style: kTitleMediumStyle.copyWith(color: MealsAppColor.white)
              ),
            ),
          ),
        ],
      ),
    ),
  );
}