import 'package:first_app/styles/Colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// System Styles
const kStatusBarLight = SystemUiOverlayStyle(
  statusBarIconBrightness: Brightness.dark,
  statusBarBrightness: Brightness.dark
);

const kStatusBarDark = SystemUiOverlayStyle(
    statusBarIconBrightness: Brightness.light,
    statusBarBrightness: Brightness.light
);

// Text styles
const kSubtitleStyle = TextStyle(
  fontSize: 14,
  fontWeight: FontWeight.w500
);

const kTitleLargeStyle = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w700
);

const kTitleMediumStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w700
);

// Button styles
final kJuicyRedButton = FilledButton.styleFrom(
  backgroundColor: MealsAppColor.juicyRed,
  foregroundColor: Colors.white,
  textStyle: const TextStyle()
);

// Other components styles