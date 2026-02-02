import 'package:grabber/features/home/model/sliders_model.dart';

class CartItemModel {
  final FruitCategoriesModel product;
  int quantity;

  CartItemModel({
    required this.product,
    this.quantity = 1,
  });
}
