import 'package:first_app/core/ui/FoodCard/FoodCard.dart';
import 'package:first_app/favourite/data/mapper/FavouriteFoodMapper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../styles/Colors.dart';
import '../../styles/Styles.dart';
import 'FavouriteScreenProvider.dart';

class FavouriteScreen extends ConsumerWidget {
  const FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDarkMode =
        (MediaQuery.of(context).platformBrightness == Brightness.dark) == true;

    final favouritesList = ref.watch(favouritesListProvider);

    return favouritesList
        .when(
          data: (data) {
            if (data.isEmpty) {
              return Center(child: Text("No favourites"));
            } else {
              return Container(
                margin: EdgeInsets.only(left: 16, right: 16),
                child: CustomScrollView(
                  scrollDirection: Axis.vertical,
                  slivers: [
                    SliverAppBar(
                      centerTitle: false,
                      pinned: true,
                      surfaceTintColor: Colors.transparent,
                      // backgroundColor: Colors.transparent,
                      // Change this to your app bg
                      title: Text(
                        "Favourites",
                        style: isDarkMode
                            ? kTitleLargeStyle.copyWith(
                                color: MealsAppColor.white,
                              )
                            : kTitleLargeStyle,
                      ),
                    ),
                    const SliverToBoxAdapter(child: SizedBox(height: 20)),
                    SliverGrid(
                      delegate: SliverChildBuilderDelegate((context, index) {
                        final food = data[index];
                        return FoodCard(
                          food: food.toFood,
                          navigateToFoodDetail: () {},
                          addToCart: () {},
                          addToFavorites: () {
                            ref.invalidate(favouritesListProvider);
                          },
                          ref: ref,
                        );
                      }, childCount: data.length),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10,
                        childAspectRatio: 0.7,
                      ),
                    ),
                  ],
                ),
              );
            }
          },
          error: (error, stackTrace) {
            return Center(child: Text("Error loading screen $error"));
          },
          loading: () {
            return Center(child: CircularProgressIndicator());
          },
        );
  }
}
