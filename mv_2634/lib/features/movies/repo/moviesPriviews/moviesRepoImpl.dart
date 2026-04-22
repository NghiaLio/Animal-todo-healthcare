import 'dart:convert';

import '../../../../core/constant/variable_environment.dart';
import '../../models/moviesPreviews.dart';
import 'moviesRepo.dart';
import 'package:http/http.dart' as http;

class MovieRepoImpl implements MovieRepo {
  final http.Client client;
  final String apiKey = VariableEnvironment.apiKey;
  final String baseUrlSearchMovie = VariableEnvironment.baseUrlSearchMovie;
  final String baseUrlDiscoverMovie = VariableEnvironment.baseUrlDiscoverMovie;

  MovieRepoImpl({http.Client? client}) : client = client ?? http.Client();

  @override
  Future<List<Movie>?> loadMovies(int page) async {
    final res = await client.get(
      Uri.parse(
        '$baseUrlDiscoverMovie?api_key=$apiKey&with_keywords=208152&language=en-US&page=$page',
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
  Future<List<Movie>?> searchMovie(String query, int page) async {
    final res = await client.get(
      Uri.parse(
        '$baseUrlSearchMovie?api_key=$apiKey&query=${Uri.encodeComponent(query)}&page=$page',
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
