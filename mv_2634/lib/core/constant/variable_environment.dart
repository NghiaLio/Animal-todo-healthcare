import 'package:flutter_dotenv/flutter_dotenv.dart';

class VariableEnvironment {
  static String _value(String key, [String fallback = '']) {
    return dotenv.env[key] ?? fallback;
  }

  static String get apiKey => _value('API_MOVIE_KEY');

  static String get baseUrlImage => _value('BASE_URL_IMAGE');
  static String get baseUrlSearchMovie => _value('BASE_URL_SEARCH_MOVIE');
  static String get baseUrlDiscoverMovie => _value('BASE_URL_DISCOVER_MOVIE');

  static String get baseUrlGetMovieDetail =>
      _value('BASE_URL_GET_MOVIE_DETAIL');
  static String get baseUrlGetMovieSimilar =>
      _value('BASE_URL_GET_MOVIE_SIMILAR');
  static String get baseUrlGetMovieVideoTrailer =>
      _value('BASE_URL_GET_MOVIE_VIDEO_TRAILER');

  static String get baseUrlYoutube =>
      _value('BASE_URL_YOUTUBE', 'https://www.youtube.com/watch?v=');
}
