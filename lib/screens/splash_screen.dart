import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mvvm_statemanagements/screens/movies_screen.dart';
import 'package:mvvm_statemanagements/services/init_getIt.dart';
import 'package:mvvm_statemanagements/services/navigation_service.dart';
import 'package:mvvm_statemanagements/view_models/favorites/favorites_provider.dart';
import 'package:mvvm_statemanagements/view_models/movies/movies_provider.dart';
import 'package:mvvm_statemanagements/widgets/my_error_widget.dart';

final initializationProvider = FutureProvider.autoDispose<void>((ref) async {
  ref.keepAlive();
  await Future.microtask(() async {
    await ref.read(favoritesProvider.notifier).loadFavorites();
    await ref.read(moviesProvider.notifier).getMovies();
  });
});

class SplashScreen extends ConsumerWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final initWatch = ref.watch(initializationProvider);
    return Scaffold(
      body: initWatch.when(
        data: (_) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            getIt<NavigationService>().navigateReplace(const MoviesScreen());
          });
          return const SizedBox.shrink();
        },
        loading: () => Center(child: CircularProgressIndicator.adaptive()),
        error: (error, stackTrace) {
          if (ref.read(moviesProvider).moviesList.isNotEmpty) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              getIt<NavigationService>().navigateReplace(const MoviesScreen());
            });
          }
          return ref.read(moviesProvider).isLoading
              ? Center(child: CircularProgressIndicator.adaptive())
              : MyErrorWidget(
                  errorText: error.toString(),
                  retryFunction: () => ref.refresh(initializationProvider),
                );
        },
      ),
    );
  }
}

//Avec Riverpod et future builder

// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter/material.dart';
// import 'package:mvvm_statemanagements/screens/movies_screen.dart';
// import 'package:mvvm_statemanagements/services/init_getit.dart';
// import 'package:mvvm_statemanagements/services/navigation_service.dart';
// import 'package:mvvm_statemanagements/view_models/movies/movies_provider.dart';

// import 'package:mvvm_statemanagements/widgets/my_error_widget.dart';

// class SplashScreen extends ConsumerWidget {
//   const SplashScreen({super.key});

//   Future<void> _loadInitialData(WidgetRef ref) async {
//     await Future.microtask(() async {
//       await ref.read(moviesProvider.notifier).getMovies();
//     });

//     // WidgetsBinding.instance.addPostFrameCallback((_) {
//     //   Provider.of<MoviesProvider>(context, listen: false).getMovies();
//     // });

//     // You can add more initial data loading here if needed
//   }

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     return Scaffold(
//       body: FutureBuilder(
//           future: _loadInitialData(ref),
//           builder: (context, snapshot) {
//             if (snapshot.connectionState == ConnectionState.waiting) {
//               return Center(child: CircularProgressIndicator.adaptive());
//             } else if (snapshot.hasError) {
//               if (ref.read(moviesProvider).moviesList.isNotEmpty) {
//                 WidgetsBinding.instance.addPostFrameCallback((_) {
//                   getIt<NavigationService>()
//                       .navigateReplace(const MoviesScreen());
//                 });
//               }
//               return ref.read(moviesProvider).isLoading
//                   ? Center(child: CircularProgressIndicator.adaptive())
//                   : MyErrorWidget(
//                       errorText: snapshot.error.toString(),
//                       retryFunction: () async {
//                         _loadInitialData(ref);
//                       });
//             } else {
//               WidgetsBinding.instance.addPostFrameCallback((_) {
//                 getIt<NavigationService>()
//                     .navigateReplace(const MoviesScreen());
//               });
//               return const SizedBox.shrink();
//             }
//           }),
//     );
//   }
// }
