import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:mvvm_statemanagements/services/init_getit.dart';
import 'package:mvvm_statemanagements/services/navigation_service.dart';
import 'package:mvvm_statemanagements/view_models/favorites/favorites_provider.dart';
import '../constants/my_app_icons.dart';
import '../widgets/movies/movies_widget.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favoritesState = ref.watch(favoritesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorite Movies'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              ref.read(favoritesProvider.notifier).clearFavorites();

              getIt<NavigationService>().showSnackbar(
                message: "Favorites cleared",
              );
            },
            icon: const Icon(MyAppIcons.delete, color: Colors.red),
          ),
        ],
      ),
      body: favoritesState.favoriteList.isEmpty
          ? Center(child: Text("No added favsorites yet!"))
          : ListView.builder(
              itemCount: favoritesState.favoriteList.length,
              itemBuilder: (context, index) {
                return MoviesWidget(
                  moviesModel:
                      favoritesState.favoriteList.reversed.toList()[index],
                  // index: index,
                ); //const Text("data");
              },
            ),
    );
  }
}
