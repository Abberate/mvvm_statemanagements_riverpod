import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConstants {
  // Fetching Movie API constants from .env file
  static final String apiKey = dotenv.get('MOVIES_API_KEY');
  static final String bearerToken = dotenv.get('MOVIES_BEARER_TOKEN');
  static final String baseUrl =
      dotenv.get('MOVIES_API_URL', fallback: 'https://api.themoviedb.org/3');
  static final Map<String, String> headers = {
    "Authorization": "Bearer $bearerToken",
    "accept": "application/json"
  };

  // Other API constants can be added here as needed
}
