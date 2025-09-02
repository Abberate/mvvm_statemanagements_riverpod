import 'package:mvvm_statemanagements/models/movies_model.dart';

class FavoritesState {
  final List<MoviesModel> favoriteList;

  FavoritesState({this.favoriteList = const []});

  FavoritesState copyWith({
    List<MoviesModel>? favoriteList,
  }) {
    return FavoritesState(
      favoriteList: favoriteList ?? this.favoriteList,
    );
  }
}
