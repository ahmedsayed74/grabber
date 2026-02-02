import 'package:grabber/features/home/model/sliders_model.dart';

abstract class FavoriteState {}

class FavoriteInitial extends FavoriteState {}

class FavoriteChanged extends FavoriteState {
  final List<FruitCategoriesModel> favorites;

  FavoriteChanged(this.favorites);
}
