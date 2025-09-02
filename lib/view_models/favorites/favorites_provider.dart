import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mvvm_statemanagements/view_models/favorites/favorites_state.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../models/movies_model.dart';

final favoritesProvider =
    StateNotifierProvider<FavoritesProvider, FavoritesState>((ref) {
  return FavoritesProvider();
});

class FavoritesProvider extends StateNotifier<FavoritesState> {
  FavoritesProvider() : super(FavoritesState());

  final favsKey = "favsKey";

  bool isFavorite(MoviesModel movieModel) {
    return state.favoriteList.any((movie) => movie.id == movieModel.id);
  }

  Future<void> addOrRemoveFromFavorites(MoviesModel movie) async {
    bool isFav = isFavorite(movie);
    List<MoviesModel> updatedList = isFav
        ? state.favoriteList.where((m) => m.id != movie.id).toList()
        : [...state.favoriteList, movie];

    state = state.copyWith(favoriteList: updatedList);
    await saveFavorites();
  }

  Future<void> saveFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> favsAsStringList =
        state.favoriteList.map((movie) => json.encode(movie.toJson())).toList();
    await prefs.setStringList(favsKey, favsAsStringList);
  }

  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    List<String>? favsAsStringList = prefs.getStringList(favsKey);
    if (favsAsStringList != null) {
      final List<MoviesModel> loadedFavorites = favsAsStringList
          .map((movieString) => MoviesModel.fromJson(json.decode(movieString)))
          .toList();
      state = state.copyWith(favoriteList: loadedFavorites);
    }
  }

  void clearFavorites() {
    state = state.copyWith(favoriteList: []);
    saveFavorites();
  }
}
