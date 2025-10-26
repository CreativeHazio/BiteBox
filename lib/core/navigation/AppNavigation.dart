import 'package:first_app/cart/ui/CartScreen.dart';
import 'package:first_app/core/navigation/Screens.dart';
import 'package:first_app/core/ui/FoodDetail/FoodDetailScreen.dart';
import 'package:first_app/favourite/ui/FavouriteScreen.dart';
import 'package:first_app/home/ui/HomeScreen.dart';
import 'package:first_app/profile/ProfileScreen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppNavigation {
  GoRouter router = GoRouter(
    routes: [
      GoRoute(
        name: Screens.homeScreen,
        path: "/",
        pageBuilder: (context, state) {
          return const MaterialPage(child: HomeScreen());
        },
      ),
      GoRoute(
        name: Screens.favouriteScreen,
        path: "/favourite",
        pageBuilder: (context, state) {
          return const MaterialPage(child: FavouriteScreen());
        },
      ),
      GoRoute(
        name: Screens.cartScreen,
        path: "/cart",
        pageBuilder: (context, state) {
          return const MaterialPage(child: CartScreen());
        },
      ),
      GoRoute(
        name: Screens.profileScreen,
        path: "/profile",
        pageBuilder: (context, state) {
          return const MaterialPage(child: ProfileScreen());
        },
      ),
    ],
  );
}
