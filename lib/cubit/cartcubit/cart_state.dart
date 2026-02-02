import 'package:grabber/features/home/model/sliders_model.dart';


abstract class CartState {}

class CartInitial extends CartState {}

class CartUpdate extends CartState {
  final List<FruitCategoriesModel> cartItem;

  CartUpdate(this.cartItem);
}
