import 'package:first_app/core/model/Food.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:transparent_image/transparent_image.dart';

import '../../../styles/Colors.dart';
import '../../../styles/Styles.dart';
import 'FoodDetailScreenProvider.dart';

class FoodDetailScreen extends ConsumerWidget {
  final Food food;

  const FoodDetailScreen({super.key, required this.food});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDarkMode =
        (MediaQuery.of(context).platformBrightness == Brightness.dark) == true;

    return Scaffold(
      body: Container(
        margin: EdgeInsets.only(left: 16, right: 16),
        child: CustomScrollView(
          scrollDirection: Axis.vertical,
          slivers: [
            SliverAppBar(
              centerTitle: false,
              leading: SizedBox(
                width: 50,
                height: 50,
                child: IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.arrow_back),
                ),
              ),
              actions: [
                SizedBox(
                  width: 50,
                  height: 50,
                  child: IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.favorite_border),
                  ),
                ),
                SizedBox(width: 10),
                SizedBox(
                  width: 50,
                  height: 50,
                  child: IconButton(onPressed: () {}, icon: Icon(Icons.share)),
                ),
              ],
            ),
            SliverToBoxAdapter(child: SizedBox(height: 20)),
            SliverToBoxAdapter(child: FoodDetailSection(context, ref, food)),
            SliverToBoxAdapter(child: SizedBox(height: 20)),
            SliverToBoxAdapter(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    "Add Ingredients",
                    style: isDarkMode
                        ? kTitleLargeStyle.copyWith(color: MealsAppColor.white)
                        : kTitleLargeStyle,
                  ),
                ],
              ),
            ),
            SliverToBoxAdapter(child: SizedBox(height: 20)),
            if(food.extraIngredients != null)
            SliverList(
              delegate: SliverChildListDelegate(List.generate(food.extraIngredients!.length, (index){
                final extraIngredient = food.extraIngredients![index];
                return FoodExtraIngredientItem(context, ref, extraIngredient, index);
              })),
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Container(
        margin: EdgeInsets.only(left: 16, right: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          spacing: 10,
          children: [
            // Expanded(child: ),
            SizedBox(
              height: 50,
              width: 130,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  backgroundColor: !isDarkMode
                      ? MealsAppColor.white
                      : MealsAppColor.darkCard,
                  foregroundColor: Colors.black,
                  side: BorderSide(color: MealsAppColor.juicyRed, width: 1.5),
                ),
                onPressed: () {},
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  spacing: 10,
                  children: [
                    Icon(
                      Icons.delete_forever_outlined,
                      color: isDarkMode
                          ? MealsAppColor.white
                          : MealsAppColor.black,
                    ),
                    Text(
                      "1",
                      style: kTitleLargeStyle.copyWith(
                        fontSize: 17,
                        color: isDarkMode
                            ? MealsAppColor.white
                            : MealsAppColor.black,
                      ),
                    ),
                    Icon(Icons.add, color: MealsAppColor.juicyRed),
                  ],
                ),
              ),
            ),
            Expanded(
              child: SizedBox(
                height: 50,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: MealsAppColor.juicyRed,
                    foregroundColor: MealsAppColor.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                    ),
                  ),
                  onPressed: () {},
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 10,
                    children: [
                      Icon(Icons.shopping_cart_outlined),
                      Text(
                        "Add to cart",
                        style: kSubtitleStyle.copyWith(
                          color: MealsAppColor.white,
                        ),
                      ),
                      Text(
                        "\$5.50",
                        style: kTitleLargeStyle.copyWith(
                          fontSize: 17,
                          color: MealsAppColor.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget FoodDetailSection(BuildContext context, WidgetRef ref, Food food) {
  final isDarkMode =
      (MediaQuery.of(context).platformBrightness == Brightness.dark) == true;

  final uiState = ref.watch(foodDetailScreenProvider(food.id).notifier);

  final selectedIndex = ref.watch(
    foodDetailScreenProvider(food.id).select((state) => state.selectedFoodSizeIndex),
  );

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Hero(
            tag: food.id,
            child: SizedBox(
              width: 200,
              height: 240,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: CachedNetworkImage(
                  fit: BoxFit.cover,
                  placeholder: (ctx, url) => Image.memory(kTransparentImage),
                  errorWidget: (ctx, url, error) => Icon(Icons.error),
                  imageUrl: food.image,
                ),
              ),
            ),
          ),
        ],
      ),
      SizedBox(height: 10),
      Text(
        food.name,
        style: isDarkMode
            ? kTitleLargeStyle.copyWith(color: MealsAppColor.white)
            : kTitleLargeStyle,
      ),
      SizedBox(height: 10),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(Icons.coffee),
              SizedBox(width: 8),
              Text(
                food.subtitle,
                style: isDarkMode
                    ? kSubtitleStyle.copyWith(color: MealsAppColor.white)
                    : kSubtitleStyle,
              ),
            ],
          ),
          Row(
            children: [
              Icon(Icons.star, color: MealsAppColor.juicyRed),
              Text(
                "${food.rating?.stars}",
                style: isDarkMode
                    ? kTitleLargeStyle.copyWith(color: MealsAppColor.white)
                    : kTitleLargeStyle,
              ),
              Text(
                "(${food.rating?.comments})",
                style: isDarkMode
                    ? kSubtitleStyle.copyWith(color: MealsAppColor.white)
                    : kSubtitleStyle,
              ),
              Icon(
                Icons.arrow_forward_ios,
                color: isDarkMode ? MealsAppColor.white : MealsAppColor.icon,
              ),
            ],
          ),
        ],
      ),
      SizedBox(height: 20),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(food.sizes!.length, (index) {
          final foodSize = food.sizes![index];
          final isSelected = selectedIndex == index;

          return GestureDetector(
            onTap: () {
              uiState.selectFoodSize(index);
            },
            child: Container(
                height: 110,
                width: 110,
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: isSelected ? Border.all(color: MealsAppColor.juicyRed, width: 1.5) : null,
                  color: isDarkMode
                      ? MealsAppColor.darkRed
                      : MealsAppColor.pinkyRed,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: 24,
                      height: 24,
                      padding: EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.transparent,
                        border: Border.all(
                          color: isSelected ? MealsAppColor.juicyRed : MealsAppColor.lightGray,
                          width: 1.5,
                        ),
                      ),
                      child: isSelected ? Container(
                        width: 16,
                        height: 16,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.redAccent,
                        ),
                      ) : null,
                    ),
                    Text(
                      foodSize.size,
                      style: isDarkMode
                          ? kSubtitleStyle.copyWith(color: MealsAppColor.white)
                          : kSubtitleStyle,
                    ),
                    Text(
                      foodSize.amount,
                      style: isDarkMode
                          ? kTitleLargeStyle.copyWith(color: MealsAppColor.white)
                          : kTitleLargeStyle,
                    ),
                  ],
                )
            ),
          );
        }),
      ),
    ],
  );
}

Widget FoodExtraIngredientItem(
  BuildContext context,
  WidgetRef ref,
  FoodExtraIngredients extraIngredients,
    int index
) {
  final isDarkMode =
      (MediaQuery.of(context).platformBrightness == Brightness.dark) == true;

  final uiState = ref.watch(foodDetailScreenProvider(extraIngredients.name).notifier);

  final selectedIndex = ref.watch(
    foodDetailScreenProvider(extraIngredients.name).select((state) => state.selectedFoodExtraIngredientsIndexList),
  );

  final isSelected = selectedIndex.contains(index);

  return GestureDetector(
    onTap: () {
      print("Add ingredient at index $index");
      uiState.toggleExtraIngredient(index);
    },
    child: Card(
      margin: EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              SizedBox(
                height: 72,
                width: 70,
                child: ClipRRect(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16),
                    bottomLeft: Radius.circular(16),
                  ),
                  child: CachedNetworkImage(
                    fit: BoxFit.cover,
                    placeholder: (ctx, url) => Image.memory(kTransparentImage),
                    errorWidget: (ctx, url, error) => Icon(Icons.error),
                    imageUrl: extraIngredients.image,
                  ),
                ),
              ),
              SizedBox(width: 20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    extraIngredients.name,
                    style: isDarkMode
                        ? kTitleMediumStyle.copyWith(
                      fontSize: 16,
                      color: MealsAppColor.white,
                    )
                        : kTitleMediumStyle.copyWith(fontSize: 16),
                  ),
                  SizedBox(height: 3),
                  Row(
                    children: [
                      Text(
                        extraIngredients.subtitle,
                        style: isDarkMode
                            ? kSubtitleStyle.copyWith(
                          fontSize: 16,
                          color: MealsAppColor.white,
                        )
                            : kSubtitleStyle.copyWith(fontSize: 16),
                      ),
                      SizedBox(width: 20),
                      Text(
                        "- ${extraIngredients.price}",
                        style: isDarkMode
                            ? kTitleMediumStyle.copyWith(
                          color: MealsAppColor.white,
                        )
                            : kTitleMediumStyle,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          Checkbox(
            value: isSelected,
            onChanged: (value) {
              uiState.toggleExtraIngredient(index);
            },
            side: BorderSide(color: MealsAppColor.lightGray),
            activeColor: MealsAppColor.juicyRed,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(4)),
            ),
          ),
        ],
      ),
    ),
  );
}
