import 'package:first_app/styles/Colors.dart';
import 'package:flutter/material.dart';

ThemeData get lightTheme {
  return ThemeData(
    scaffoldBackgroundColor: MealsAppColor.lightBg,
    useMaterial3: true,
    fontFamily: Font.Archivo,
    colorScheme: ColorScheme.fromSeed(seedColor: MealsAppColor.juicyRed),
    buttonTheme: const ButtonThemeData(),
    cardTheme: const CardThemeData(
      color: MealsAppColor.lightCard,
      shadowColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
    ),
    textTheme: const TextTheme(
      bodyMedium: TextStyle(color: MealsAppColor.darkGray, fontSize: 14),
      bodyLarge: TextStyle(color: MealsAppColor.darkGray, fontSize: 16),
      bodySmall: TextStyle(color: MealsAppColor.darkGray, fontSize: 13),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: MealsAppColor.juicyRed,
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
      ),
    ),
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(
        backgroundColor: MealsAppColor.pinkyRed,
        foregroundColor: MealsAppColor.icon,
      ),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: MealsAppColor.lightBg,
      centerTitle: false,
      elevation: 0,
    ),
  );
}

ThemeData get darkTheme {
  return ThemeData(
    scaffoldBackgroundColor: MealsAppColor.darkBg,
    useMaterial3: true,
    fontFamily: Font.Archivo,
    colorScheme: ColorScheme.fromSeed(seedColor: MealsAppColor.juicyRed),
    buttonTheme: const ButtonThemeData(),
    cardTheme: const CardThemeData(
      color: MealsAppColor.darkCard,
      shadowColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: MealsAppColor.juicyRed,
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
      ),
    ),
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(
        backgroundColor: MealsAppColor.darkRed,
        foregroundColor: MealsAppColor.white,
      ),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: MealsAppColor.darkBg,
      centerTitle: false,
      elevation: 0,
    ),
  );
}

class Font {
  static const String Archivo = "Archivo";
}
