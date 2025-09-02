import 'package:mvvm_statemanagements/models/movies_genre.dart';
import 'package:mvvm_statemanagements/models/movies_model.dart';

class MoviesState {
  final int currentPage;
  final bool isLoading;
  final String fetchMoviesError;

  final List<MoviesModel> moviesList;
  final List<MoviesGenre> genreList;

  MoviesState({
    this.currentPage = 1,
    this.isLoading = false,
    this.fetchMoviesError = '',
    this.moviesList = const [],
    this.genreList = const [],
  });

  MoviesState copyWith({
    int? currentPage,
    bool? isLoading,
    String? fetchMoviesError,
    List<MoviesModel>? moviesList,
    List<MoviesGenre>? genreList,
  }) {
    return MoviesState(
      currentPage: currentPage ?? this.currentPage,
      isLoading: isLoading ?? this.isLoading,
      fetchMoviesError: fetchMoviesError ?? this.fetchMoviesError,
      moviesList: moviesList ?? this.moviesList,
      genreList: genreList ?? this.genreList,
    );
  }
}
