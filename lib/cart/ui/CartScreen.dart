import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/dummyData/FoodCartItemDD.dart';
import '../../styles/Colors.dart';
import '../../styles/Styles.dart';
import '../model/FoodCartItem.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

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
              pinned: true,
              surfaceTintColor: Colors.transparent,
              // backgroundColor: Colors.transparent,
              // Change this to your app bg
              title: Text(
                "Cart",
                style: isDarkMode
                    ? kTitleLargeStyle.copyWith(color: MealsAppColor.white)
                    : kTitleLargeStyle,
              ),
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
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.delete_forever_outlined),
                  ),
                ),
              ],
            ),
            SliverToBoxAdapter(child: SizedBox(height: 20)),
            SliverPersistentHeader(
              pinned: true,
              delegate: _PromoHeaderDelegate(
                child: PromoCard(context),
                minHeight: 80,
                maxHeight: 80,
              ),
            ),
            SliverToBoxAdapter(child: SizedBox(height: 20)),
            SliverList(
              delegate: SliverChildListDelegate([
                for (final cartItem in foodCartItemDD)
                  CartItem(context, cartItem),
                for (final cartItem in foodCartItemDD)
                  CartItem(context, cartItem),
                for (final cartItem in foodCartItemDD)
                  CartItem(context, cartItem),
              ]),
            ),
            SliverToBoxAdapter(child: SizedBox(height: 20)),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Container(
        margin: EdgeInsets.only(left: 16, right: 16),
        child: SizedBox(
          height: 50,
          child: FilledButton(
            style: FilledButton.styleFrom(
                backgroundColor: MealsAppColor.juicyRed,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(20))
                )
            ),
            onPressed: () {},
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [Text("Checkout", style: kTitleMediumStyle.copyWith(color: MealsAppColor.white),), SizedBox(width: 10), Text("\$18.3", style: kTitleLargeStyle.copyWith(color: MealsAppColor.white),)],
            ),
          ),
        ),
      ),
    );
  }
}

Widget PromoCard(BuildContext context) {
  final isDarkMode =
      (MediaQuery.of(context).platformBrightness == Brightness.dark) == true;

  return Card(
    child: Padding(
      padding: EdgeInsets.all(10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(Icons.discount),
              SizedBox(width: 5),
              Text(
                "Promo code",
                style: isDarkMode
                    ? kSubtitleStyle.copyWith(
                        fontSize: 16,
                        color: MealsAppColor.white,
                      )
                    : kSubtitleStyle.copyWith(fontSize: 16),
              ),
            ],
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: MealsAppColor.juicyRed,
            ),
            onPressed: () {},
            child: Text(
              "Apply",
              style: kTitleMediumStyle.copyWith(color: MealsAppColor.white),
            ),
          ),
        ],
      ),
    ),
  );
}

class _PromoHeaderDelegate extends SliverPersistentHeaderDelegate {
  final Widget child;
  final double minHeight;
  final double maxHeight;

  const _PromoHeaderDelegate({
    required this.child,
    required this.minHeight,
    required this.maxHeight,
  });

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return SizedBox.expand(child: child);
  }

  @override
  double get maxExtent => maxHeight;

  @override
  double get minExtent => minHeight;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return oldDelegate.minExtent != minHeight ||
        oldDelegate.maxExtent != maxHeight;
  }
}

Widget CartItem(BuildContext context, FoodCartItem cartItem) {
  final isDarkMode =
      (MediaQuery.of(context).platformBrightness == Brightness.dark) == true;

  return Card(
    margin: EdgeInsets.only(bottom: 10),
    child: Padding(
      padding: EdgeInsets.only(right: 10),
      child: Row(
        children: [
          SizedBox(
            height: 100,
            width: 95,
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                bottomLeft: Radius.circular(16),
              ),
              child: Image.asset(cartItem.image, fit: BoxFit.cover),
            ),
          ),
          SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  cartItem.name,
                  style: isDarkMode
                      ? kTitleMediumStyle.copyWith(color: MealsAppColor.white)
                      : kTitleMediumStyle,
                ),
                SizedBox(height: 3),
                Text(
                  cartItem.subtitle,
                  style: isDarkMode
                      ? kSubtitleStyle.copyWith(color: MealsAppColor.white)
                      : kSubtitleStyle,
                ),
                SizedBox(height: 10),
                Text(
                  "\$${cartItem.basePrice}",
                  style: isDarkMode
                      ? kTitleLargeStyle.copyWith(color: MealsAppColor.white)
                      : kTitleLargeStyle,
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            spacing: 25,
            children: [
              InkWell(
                onTap: () {},
                borderRadius: BorderRadius.all(Radius.circular(50)),
                child: Padding(padding: EdgeInsets.all(5),child: Icon(
                  Icons.delete_forever_outlined,
                  color: isDarkMode ? MealsAppColor.white : MealsAppColor.icon,
                ),),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                spacing: 10,
                children: [
                  SizedBox(
                    width: 24,
                    height: 24,
                    child: IconButton(
                      style: IconButton.styleFrom(
                        padding: EdgeInsets.zero,
                        backgroundColor: MealsAppColor.juicyRed,
                        foregroundColor: MealsAppColor.white,
                        iconSize: 16,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: () {},
                      icon: Icon(Icons.remove),
                    ),
                  ),
                  Text(
                    cartItem.count,
                    style: isDarkMode
                        ? kSubtitleStyle.copyWith(color: MealsAppColor.white)
                        : kSubtitleStyle,
                  ),
                  SizedBox(
                    width: 24,
                    height: 24,
                    child: IconButton(
                      style: IconButton.styleFrom(
                        padding: EdgeInsets.zero,
                        backgroundColor: MealsAppColor.juicyRed,
                        foregroundColor: MealsAppColor.white,
                        iconSize: 16,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: () {},
                      icon: Icon(Icons.add),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

Widget TotalCard() {
  return Container(
    width: double.infinity,
    padding: EdgeInsets.all(10),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
    ),
    child: Expanded(
      child: Column(
        spacing: 10,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text("Subtotal"), Text("\$15.3")],
          ),
          Divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text("Delivery"), Text("\$3")],
          ),
          Divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text("Total"), Text("\$18.3")],
          ),
        ],
      ),
    ),
  );
}
