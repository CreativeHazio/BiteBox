import 'dart:ffi';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:first_app/cart/ui/CartScreen.dart';
import 'package:first_app/core/Constants.dart';
import 'package:first_app/home/model/FoodCategory.dart';
import 'package:first_app/home/ui/HomeScreen.dart';
import 'package:first_app/profile/ProfileScreen.dart';
import 'package:first_app/styles/Colors.dart';
import 'package:first_app/styles/Themes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/dummyData/FoodDD.dart';
import 'favourite/ui/FavouriteScreen.dart';
import 'firebase_options.dart';

import 'package:sqflite/sqflite.dart' as sql;
import 'package:sqflite/sqlite_api.dart';
import 'package:path/path.dart' as path;


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  // final dbPath = await sql.getDatabasesPath();
  // await sql.deleteDatabase(path.join(dbPath, Constants.databaseName));
  runApp(
    ProviderScope(
      child: MaterialApp(
        theme: lightTheme,
        darkTheme: darkTheme,
        debugShowCheckedModeBanner: false,
        home: const CustomBottomNav(),
      ),
    ),
  );
}

class CustomBottomNav extends StatefulWidget {
  const CustomBottomNav({super.key});

  @override
  State<CustomBottomNav> createState() => _CustomBottomNavState();
}

class _CustomBottomNavState extends State<CustomBottomNav> {
  int selectedIndex = 0;

  final bottomNavItems = [
    {'icon': Icons.home_outlined, 'label': 'Home'},
    {'icon': Icons.favorite_border, 'label': 'Wishlist'},
    {'icon': Icons.shopping_cart_outlined, 'label': 'Cart'},
    {'icon': Icons.person_outline, 'label': 'Profile'},
  ];

  final screens = [
    HomeScreen(),
    FavouriteScreen(),
    CartScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final isDarkMode =
        (MediaQuery.of(context).platformBrightness == Brightness.dark) == true;
    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 200),
        transitionBuilder: (child, animation) {
          return SlideTransition(
            position: Tween<Offset>(
              begin: Offset(1, 0),
              end: Offset(0, 0),
            ).animate(animation),
            child: child,
          );
        },
        child: screens[selectedIndex],
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
          height: 100,
          decoration: BoxDecoration(
            color: isDarkMode ? MealsAppColor.darkBg : MealsAppColor.white,
            boxShadow: [
              BoxShadow(
                color: isDarkMode
                    ? MealsAppColor.lightGray
                    : MealsAppColor.darkGray,
                blurRadius: 8,
                offset: Offset(0, -4),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(bottomNavItems.length, (index) {
              final isSelected = selectedIndex == index;
              final item = bottomNavItems[index];

              return GestureDetector(
                onTap: () => setState(() => selectedIndex = index),
                child: AnimatedContainer(
                  duration: Duration(milliseconds: 200),
                  width: isSelected ? null : 48,
                  height: 48,
                  padding: isSelected
                      ? EdgeInsets.symmetric(horizontal: 16, vertical: 8)
                      : EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? MealsAppColor.juicyRed
                        : isDarkMode
                        ? MealsAppColor.darkRed
                        : MealsAppColor.pinkyRed,
                    borderRadius: BorderRadius.circular(isSelected ? 99 : 50),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        item['icon'] as IconData,
                        color: isSelected
                            ? MealsAppColor.white
                            : isDarkMode
                            ? MealsAppColor.white
                            : MealsAppColor.icon,
                        size: 18,
                      ),
                      if (isSelected) ...[
                        SizedBox(width: 8),
                        Text(
                          item['label'] as String,
                          style: TextStyle(color: Colors.white),
                        ),
                      ],
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

void addDataToFirestore() async {
  final firestore = FirebaseFirestore.instance;

  for (final food in foodDD) {
    await firestore.collection('meals').doc(food.id).set(food.toMap());
  }
}
