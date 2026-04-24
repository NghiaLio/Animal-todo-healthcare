import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../../core/constant/variable_environment.dart';
import '../../models/movie_detail_model.dart';
import '../../models/movie_preview_model.dart';
import 'detail_repository.dart';

class MovieDetailImpl implements MovieDetailRepo {
  final http.Client client;
  String get apiKey => VariableEnvironment.apiKey;
  String get baseUrl => VariableEnvironment.baseUrlMovie;
  String get baseUrlYoutube => VariableEnvironment.baseUrlYoutube;

  MovieDetailImpl({http.Client? client}) : client = client ?? http.Client();

  @override
  Future<MovieDetail?> getMovieDetail(int id, String type) async {
    final endpoint = type == 'Animal Movie' ? 'movie' : 'tv';
    final url = '$baseUrl/$endpoint/$id';
    final res = await client.get(
      Uri.parse('$url?api_key=$apiKey&append_to_response=credits'),
    );
    if (res.statusCode == 200) {
      final jsonResponse = json.decode(res.body);
      return MovieDetail.fromJson(jsonResponse);
    } else {
      throw Exception('Failed to get movie detail');
    }
  }

  @override
  Future<List<Movie>?> getSimilarMovies(int id, int page, String type) async {
    final endpoint = type == 'Animal Movie' ? 'movie' : 'tv';
    final url = '$baseUrl/$endpoint/$id/similar';
    final res = await client.get(Uri.parse('$url?api_key=$apiKey&page=$page'));
    if (res.statusCode == 200) {
      final jsonResponse = json.decode(res.body);
      final List<dynamic> jsonList = jsonResponse['results'];
      return jsonList.map((e) => Movie.fromJson(e)).toList();
    } else {
      throw Exception('Failed to get similar movies');
    }
  }

  @override
  Future<String?> getMovieVideoTrailer(int id, String type) async {
    final endpoint = type == 'Animal Movie' ? 'movie' : 'tv';
    final url = '$baseUrl/$endpoint/$id/videos';
    final res = await client.get(Uri.parse('$url?api_key=$apiKey'));
    if (res.statusCode == 200) {
      final jsonResponse = json.decode(res.body);
      final List<dynamic> jsonList = jsonResponse['results'] as List<dynamic>;
      if (jsonList.isNotEmpty) {
        for (var item in jsonList) {
          if (item['type'] == 'Trailer' && item['site'] == 'YouTube') {
            return item['key'];
          }
        }
      }
    } else {
      throw Exception('Failed to get movie video trailer');
    }
    return null;
  }
}
