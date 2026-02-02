abstract class QuantityState {}

class QuantityInitial extends QuantityState {}

class QuantityUpdated extends QuantityState {
  final Map<String, int> quantities;
  final double totalPrice;

  QuantityUpdated(this.quantities, this.totalPrice);
}
