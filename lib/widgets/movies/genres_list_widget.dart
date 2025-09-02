import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import '/constants/my_app_constants.dart';
import '/models/movies_genre.dart';
import '/models/movies_model.dart';
import '/utils/genre_utils.dart';

class GenresListWidget extends ConsumerWidget {
  const GenresListWidget({super.key, required this.moviesModel});
  final MoviesModel moviesModel;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    List<MoviesGenre> moviesGenre =
        GenreUtils.movieGenresNames(moviesModel.genreIds, ref);
    return Wrap(
      children: List.generate(
        moviesGenre.length,
        (index) => chipWidget(
          genreName: moviesGenre[index].name,
          context: context,
        ),
      ),
    );
  }

  Widget chipWidget(
      {required String genreName, required BuildContext context}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          color: Theme.of(context).colorScheme.surface.withValues(alpha: 0.2),
          border: Border.all(
            color: Theme.of(context).colorScheme.surface,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          child: Text(
            genreName,
            style: TextStyle(
                color: Theme.of(context).colorScheme.onSurface, fontSize: 14),
          ),
        ),
      ),
    );
  }
}
