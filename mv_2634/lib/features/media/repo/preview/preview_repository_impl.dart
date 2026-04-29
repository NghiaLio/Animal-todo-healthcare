import 'dart:convert';

import '../../../../core/constant/variable_environment.dart';
import '../../models/movie_preview_model.dart';
import 'preview_repository.dart';
import 'package:http/http.dart' as http;

class MovieRepoImpl implements MovieRepo {
  final http.Client client;
  String get apiKey => VariableEnvironment.apiKey;
  String get baseUrl => VariableEnvironment.baseUrlMovie;
  String get baseUrlYoutube => VariableEnvironment.baseUrlYoutube;

  MovieRepoImpl({http.Client? client}) : client = client ?? http.Client();

  @override
  Future<List<Movie>?> loadMovies(int page, String type, {int? genreId}) async {
    final endpoint = type == 'Animal Movie' ? 'movie' : 'tv';
    final genreQuery = (genreId != null && genreId > 0)
        ? '&with_genres=$genreId'
        : '';
    final res = await client.get(
      Uri.parse(
        '$baseUrl/discover/$endpoint?api_key=$apiKey&with_keywords=208152&language=en-US&page=$page$genreQuery',
      ),
    );

    if (res.statusCode == 200) {
      final jsonResponse = json.decode(res.body);
      final List<dynamic> jsonList = jsonResponse['results'];
      return jsonList.map((e) => Movie.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load discovered movies');
    }
  }

  @override
  Future<List<Movie>?> searchMovie(String query, int page, String type) async {
    final endpoint = type == 'Animal Movie' ? 'movie' : 'tv';
    final res = await client.get(
      Uri.parse(
        '$baseUrl/search/$endpoint?api_key=$apiKey&query=${Uri.encodeComponent(query)}&page=$page',
      ),
    );

    if (res.statusCode == 200) {
      final jsonResponse = json.decode(res.body);
      final List<dynamic> jsonList = jsonResponse['results'];
      return jsonList.map((e) => Movie.fromJson(e)).toList();
    } else {
      throw Exception('Failed to search movies');
    }
  }
}
