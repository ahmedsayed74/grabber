import 'package:flutter/material.dart';


// CarouselSliderWidget
class CarouselSliderModel {
  final String title;
  final Color titleColor;
  final String subTitle;
  final Color subTitleColor;
  final String image;
  final Color color;
  final Color buttonColor;
  final Color buttonTextColor;

  CarouselSliderModel({
    required this.titleColor,
    required this.subTitleColor,
    required this.buttonColor,
    required this.buttonTextColor,
    required this.title,
    required this.subTitle,
    required this.image,
    required this.color,
  });
}


// CategoriesItemWidget
class CategoriesItemModel {
  final String image;
  final String title;
  CategoriesItemModel({required this.image, required this.title});
}

// FruitCategoriesWidget

class FruitCategoriesModel {
  final String image;
  final String title;
  final double rate;
  final double price;

  FruitCategoriesModel({required this.image, required this.title, required this.rate, required this.price});
}
