import 'package:first_app/styles/Colors.dart';
import 'package:first_app/styles/Styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/model/OfferCard.dart';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:transparent_image/transparent_image.dart';

Widget OfferCardWidget({
  required Function() action,
  required OfferCard offerCard,
}) {
  return Container(
    padding: EdgeInsetsGeometry.only(left: 20),
    width: double.infinity,
    height: 150,
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [MealsAppColor.strawberryRed, MealsAppColor.watermelonRed],
      ),
      borderRadius: BorderRadius.circular(16),
    ),

    child: Stack(
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                offerCard.name,
                style: kTitleMediumStyle.copyWith(color: MealsAppColor.white),
              ),
              Text(
                offerCard.discount,
                style: kTitleLargeStyle.copyWith(color: MealsAppColor.white),
              ),
              Text(
                offerCard.dateRange,
                style: kSubtitleStyle.copyWith(color: MealsAppColor.white),
              ),
              SizedBox(height: 10),
              FilledButton(
                onPressed: action,
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                ),
                child: Text(
                  "Get Now",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Align(
            alignment: Alignment.centerRight,
            child: CachedNetworkImage(
              imageUrl:
                  "https://plus.unsplash.com/premium_photo-1684534125661-614f59f16f2e?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTN8fGJ1cmdlciUyMCUyNiUyMGZyaWVzJTIwd2l0aG91dCUyMGJhY2tncm91bmR8ZW58MHx8MHx8fDA%3D&auto=format&fit=crop&q=60&w=900",
              fit: BoxFit.cover,
              width: 170,
              height: 150,
            ),
          ),
        ),
      ],
    ),
  );
}
