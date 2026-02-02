
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grabber/cubit/favcubit/favorite_state.dart';
import 'package:grabber/features/home/model/sliders_model.dart';

class FavoriteCubit extends Cubit<FavoriteState> {
  FavoriteCubit() : super(FavoriteInitial());

  final List<FruitCategoriesModel> _favorites = [];

  void toggleFavorite(FruitCategoriesModel product) {
    if (isFavorite(product)) {
      _favorites.removeWhere((p) => p.title == product.title);
    } else {
      _favorites.add(product);
    }

    emit(FavoriteChanged(List.from(_favorites)));
  }

  bool isFavorite(FruitCategoriesModel product) {
    return _favorites.any((p) => p.title == product.title);
  }
}
