import 'package:dio/dio.dart';
import '../constants/api_constants.dart';
import '../models/movies_genre.dart';
import '../models/movies_model.dart';

class ApiService {
  Future<List<MoviesModel>> fetchMovies({int page = 1}) async {
    Dio dio = Dio();

    final url = "${ApiConstants.baseUrl}/movie/popular";
    final response = await dio
        .get(
      url,
      queryParameters: {
        "language": "fr-FR",
        "page": page,
      },
      options: Options(
        headers: ApiConstants.headers,
      ),
    )
        .timeout(
      const Duration(seconds: 10),
      onTimeout: () {
        throw Exception("Request timed out");
      },
    );
    if (response.statusCode == 200) {
      final data = response.data;

      final List<dynamic> elements = data['results'];
      final List<MoviesModel> movies =
          elements.map((movie) => MoviesModel.fromMap(movie)).toList();
      return movies;
    } else {
      throw Exception("Failed to load Movies: ${response.statusCode}");
    }
  }

  Future<List<MoviesGenre>> fetchGenres() async {
    Dio dio = Dio();

    final url = "${ApiConstants.baseUrl}/genre/movie/list";
    final response = await dio
        .get(
      url,
      queryParameters: {
        "language": "fr",
      },
      options: Options(
        headers: ApiConstants.headers,
      ),
    )
        .timeout(
      const Duration(seconds: 10),
      onTimeout: () {
        throw Exception("Request timed out");
      },
    );
    if (response.statusCode == 200) {
      final data = response.data;

      final List<dynamic> elements = data['genres'];
      final List<MoviesGenre> genres =
          elements.map((genre) => MoviesGenre.fromMap(genre)).toList();
      return genres;
    } else {
      throw Exception("Failed to load Movies: ${response.statusCode}");
    }
  }
}
