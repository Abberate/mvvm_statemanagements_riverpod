import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/movies_genre.dart';
import '../repository/movies_repository.dart';
import '../services/init_getit.dart';
import '../view_models/movies/movies_provider.dart';

class GenreUtils {
  static List<MoviesGenre> movieGenresNames(List<int> genreIds, WidgetRef ref) {
    // final moviesRepository = getIt<MoviesRepository>();
    final moviesState = ref.watch(moviesProvider);
    final cachedGenres = moviesState.genreList;
    List<MoviesGenre> genres = [];

    for (var genreId in genreIds) {
      var genreN = cachedGenres.firstWhere((g) => g.id == genreId,
          orElse: () => MoviesGenre(id: 5448484, name: 'Inconnus'));
      genres.add(genreN);
    }

    return genres;
  }
}
