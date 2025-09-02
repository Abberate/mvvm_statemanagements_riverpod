import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mvvm_statemanagements/models/movies_model.dart';
import 'package:mvvm_statemanagements/repository/movies_repository.dart';
import 'package:mvvm_statemanagements/services/init_getit.dart';
import 'package:mvvm_statemanagements/view_models/movies/movies_state.dart';

final moviesProvider =
    StateNotifierProvider<MoviesProvider, MoviesState>((ref) {
  return MoviesProvider();
});

final currentMovie = Provider.family<MoviesModel, int>((ref, index) {
  final moviesState = ref.watch(moviesProvider);
  return moviesState.moviesList[index];
});

class MoviesProvider extends StateNotifier<MoviesState> {
  MoviesProvider() : super(MoviesState());

  final MoviesRepository _moviesRepository = getIt<MoviesRepository>();

  Future<void> getMovies() async {
    if (state.isLoading) return;

    state = state.copyWith(isLoading: true);
    try {
      if (state.genreList.isEmpty) {
        // or _genresList.addAll(await _moviesRepository.fetchGenres());
        final genres = await _moviesRepository.fetchGenres();
        state = state.copyWith(genreList: genres);
      }
      List<MoviesModel> movies =
          await _moviesRepository.fetchMovie(page: state.currentPage);
      // final updatedMoviesList = List<MoviesModel>.from(state.moviesList)
      //   ..addAll(movies);
      final updatedMoviesList = [...state.moviesList, ...movies];

      state = state.copyWith(
        moviesList: updatedMoviesList,
        currentPage: state.currentPage + 1,
        fetchMoviesError: "",
      );
    } catch (e) {
      final errorMessage = e.toString();
      state = state.copyWith(fetchMoviesError: errorMessage);
      rethrow;
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }
}
