import 'package:flutter_dotenv/flutter_dotenv.dart';

class VariableEnvironment {
  static String _value(String key, [String fallback = '']) {
    return dotenv.env[key] ?? fallback;
  }

  static String get apiKey => _value('API_MOVIE_KEY');

  static String get baseUrlMovie => _value('BASE_URL_MOVIE');
  static String get baseUrlImage => _value('BASE_URL_IMAGE');

  static String get baseUrlYoutube =>
      _value('BASE_URL_YOUTUBE', 'https://www.youtube.com/watch?v=');
}
