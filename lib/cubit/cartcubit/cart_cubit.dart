import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grabber/cubit/cartcubit/cart_state.dart';
import 'package:grabber/features/home/model/sliders_model.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInitial());

  final List<FruitCategoriesModel> _cartItems = [];

  void addToCart(FruitCategoriesModel product) {
    _cartItems.add(product);
    emit(CartUpdate(List.from(_cartItems)));
  }

  void removeFromCart(FruitCategoriesModel product) {
    _cartItems.removeWhere((p) => p.title == product.title);
    emit(CartUpdate(List.from(_cartItems)));
  }

  List<FruitCategoriesModel> get items => _cartItems;
}
