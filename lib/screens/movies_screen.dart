import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:math';

import 'package:flutter/material.dart';

import '../constants/my_app_icons.dart';
import '../enums/theme_enums.dart';
import '../models/movies_genre.dart';
import '../repository/movies_repository.dart';
import '../screens/favorites_screen.dart';
import '../services/init_getit.dart';
import '../services/navigation_service.dart';
import '../view_models/movies/movies_provider.dart';
import '../view_models/theme_provider.dart';
import '../widgets/movies/movies_widget.dart';

class MoviesScreen extends StatelessWidget {
  const MoviesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Popular Movies'),
        actions: [
          IconButton(
            onPressed: () {
              // getIt<NavigationService>().showDialog(
              //     context,
              //     Center(
              //       child: Container(
              //         padding: const EdgeInsets.all(20.0),
              //         width: MediaQuery.of(context).size.width * 0.8,
              //         decoration: BoxDecoration(
              //           color: Theme.of(context).cardColor,
              //           borderRadius: BorderRadius.circular(5.0),
              //         ),
              //         child: Text(
              //           "This is a dialog",
              //           style: TextStyle(
              //               fontSize: 15.0,
              //               color: Theme.of(context).primaryColor),
              //         ),
              //       ),
              //     ));
              getIt<NavigationService>().navigate(FavoritesScreen());
            },
            icon: const Icon(MyAppIcons.favoriteRounded, color: Colors.red),
          ),
          Consumer(builder: (context, ref, child) {
            final themeProviderState = ref.watch(themeProvider);
            return IconButton(
              onPressed: () async {
                await ref.read(themeProvider.notifier).toggleTheme();
              },
              icon: Icon(
                themeProviderState == ThemeEnums.dark
                    ? MyAppIcons.lightMode
                    : MyAppIcons.darkMode,
              ),
            );
          }),
        ],
      ),
      body: Consumer(builder: (context, WidgetRef ref, child) {
        final movieState = ref.watch(moviesProvider);

        if (movieState.isLoading && movieState.moviesList.isEmpty) {
          return Center(child: CircularProgressIndicator.adaptive());
        } else if (movieState.fetchMoviesError.isNotEmpty) {
          return Center(child: Text(movieState.fetchMoviesError));
        }
        return NotificationListener<ScrollNotification>(
          onNotification: (ScrollNotification scrollinfo) {
            if (scrollinfo.metrics.pixels ==
                    scrollinfo.metrics.maxScrollExtent &&
                !movieState.isLoading) {
              ref.read(moviesProvider.notifier).getMovies();
              return true;
            }
            return false;
          },
          child: ListView.builder(
              itemCount: movieState.moviesList.length,
              itemBuilder: (context, index) {
                return MoviesWidget(
                  moviesModel: movieState.moviesList[index],
                );
              }),
        );
      }),
    );
  }
}
