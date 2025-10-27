import 'dart:io';

import 'package:first_app/core/ui/FoodCard/FoodCard.dart';
import 'package:first_app/core/model/Food.dart';
import 'package:first_app/home/ui/widget/FoodCategory.dart';
import 'package:first_app/home/ui/widget/OfferCard.dart';
import 'package:first_app/styles/Colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/data/remote/MealsFirestoreData.dart';
import '../../core/ui/FoodCard/FoodCardProvider.dart';
import '../../styles/Styles.dart';
import '../model/FoodCategory.dart';
import '../../core/model/OfferCard.dart';
import '../../core/ui/FoodDetail/FoodDetailScreen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  void _navigateToFoodDetail(BuildContext context, Food food) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (ctx) => FoodDetailScreen(food: food)),
    );
  }

  void _openBottomSheet(BuildContext context) {
    if (Platform.isIOS) {
      showCupertinoDialog(
        context: context,
        builder: (ctx) {
          return CupertinoAlertDialog(
            title: Text("Alert on iPhone"),
            content: Text("This is an alert on iPhone"),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text("Okay bro"),
              ),
            ],
          );
        },
      );
    } else {
      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          duration: Duration(seconds: 5),
          content: Text("SnackBar on Android"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDarkMode =
        (MediaQuery.of(context).platformBrightness == Brightness.dark) == true;

    final meals = ref.watch(firestoreMealsProvider);
    final mealsCategory = ref.watch(firestoreMealsCategoryProvider);

    return Container(
      margin: EdgeInsets.only(left: 16, right: 16),
      child: CustomScrollView(
        scrollDirection: Axis.vertical,
        slivers: [
          SliverAppBar(
            centerTitle: false,
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Hello 👋",
                  style: isDarkMode
                      ? kSubtitleStyle.copyWith(color: MealsAppColor.white)
                      : kSubtitleStyle,
                ),
                SizedBox(height: 5),
                Text(
                  "Foodie",
                  style: isDarkMode
                      ? kTitleMediumStyle.copyWith(color: MealsAppColor.white)
                      : kTitleMediumStyle,
                ),
              ],
            ),
            actions: [
              Row(
                children: [
                  SizedBox(
                    width: 48,
                    height: 48,
                    child: IconButton(
                      onPressed: () {},
                      iconSize: 16,
                      icon: Icon(Icons.search),
                    ),
                  ),
                  SizedBox(width: 10),
                  SizedBox(
                    width: 48,
                    height: 48,
                    child: IconButton(
                      onPressed: () {},
                      iconSize: 16,
                      icon: Icon(Icons.notifications_none),
                    ),
                  ),
                ],
              ),
            ],
          ),
          SliverToBoxAdapter(child: SizedBox(height: 20)),
          SliverToBoxAdapter(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: mealsCategory.when(
                data: (data) {
                  final categories = data.docs.map((data) => FoodCategoryModel.fromFirestore(data.data())).toList();
                  return Row(
                    children: List.generate(categories.length, (index) {
                      return FoodCategoryItem(category: categories[index]);
                    }),
                  );
                },
                error: (error, stacktrace) {
                  return Text(error.toString());
                },
                loading: () {
                  return CircularProgressIndicator();
                },
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 20)),
          SliverToBoxAdapter(
            child: OfferCardWidget(
              action: () => _openBottomSheet(context),
              offerCard: OfferCard(
                name: "New Year Offer",
                discount: "30% OFF",
                dateRange: "20 - 31 Aug",
              ),
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 20)),
          SliverToBoxAdapter(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Best Seller",
                  style: isDarkMode
                      ? kTitleLargeStyle.copyWith(color: MealsAppColor.white)
                      : kTitleLargeStyle,
                ),
                TextButton(onPressed: () {}, child: Text("See All")),
              ],
            ),
          ),
          meals.when(
            data: (data) {
              final foods = data.docs
                  .map((snapshot) => Food.fromMap(snapshot.data()))
                  .toList();
              return SliverGrid(
                delegate: SliverChildBuilderDelegate((context, index) {
                  final food = foods[index];
                  return FoodCard(
                    addToCart: () {},
                    addToFavorites: () {},
                    food: food,
                    navigateToFoodDetail: () {
                      _navigateToFoodDetail(context, food);
                    },
                    ref: ref,
                  );
                }, childCount: foods.length),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 0.7,
                ),
              );
            },
            error: (err, stacktrace) {
              return SliverToBoxAdapter(child: Text(err.toString()));
            },
            loading: () {
              return const SliverToBoxAdapter(child: CircularProgressIndicator());
            },
          ),
        ],
      ),
    );
  }
}
