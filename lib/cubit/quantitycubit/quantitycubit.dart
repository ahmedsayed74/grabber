import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grabber/cubit/quantitycubit/quantitystate.dart';
import 'package:grabber/features/home/model/sliders_model.dart';

class QuantityCubit extends Cubit<QuantityState> {
  QuantityCubit() : super(QuantityInitial());

  final Map<String, int> _quantities = {};

  void initProduct(FruitCategoriesModel product) {
    _quantities.putIfAbsent(product.title, () => 1);
    _emit();
  }

  void increase(FruitCategoriesModel product) {
    _quantities[product.title] =
        (_quantities[product.title] ?? 1) + 1;
    _emit();
  }

  void decrease(FruitCategoriesModel product) {
    if ((_quantities[product.title] ?? 1) > 1) {
      _quantities[product.title] =
          _quantities[product.title]! - 1;
      _emit();
    }
  }

  int getQty(FruitCategoriesModel product) {
    return _quantities[product.title] ?? 1;
  }

  double total(List<FruitCategoriesModel> items) {
    double sum = 0;
    for (final item in items) {
      final qty = _quantities[item.title] ?? 1;
      sum += item.price * qty;
    }
    return sum;
  }

  void _emit() {
    emit(QuantityUpdated(Map.from(_quantities), 0));
  }
}
