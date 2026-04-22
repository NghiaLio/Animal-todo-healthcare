import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../../core/constant/variable_environment.dart';
import '../../models/moviesDetails.dart';
import '../../models/moviesPreviews.dart';
import 'movieDetailRepo.dart';

class MovieDetailImpl implements MovieDetailRepo {
  final http.Client client;
  final String apiKey = VariableEnvironment.apiKey;
  final String baseUrlGetMovieDetail =
      VariableEnvironment.baseUrlGetMovieDetail;
  final String baseUrlGetMovieSimilar =
      VariableEnvironment.baseUrlGetMovieSimilar;
  final String baseUrlGetMovieVideoTrailer =
      VariableEnvironment.baseUrlGetMovieVideoTrailer;
  final String baseUrlYoutube = VariableEnvironment.baseUrlYoutube;

  MovieDetailImpl({http.Client? client}) : client = client ?? http.Client();

  @override
  Future<MovieDetail?> getMovieDetail(int id) async {
    final url = baseUrlGetMovieDetail.replaceAll('{movie_id}', id.toString());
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
  Future<List<Movie>?> getSimilarMovies(int id, int page) async {
    final url = baseUrlGetMovieSimilar.replaceAll('{movie_id}', id.toString());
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
  Future<String?> getMovieVideoTrailer(int id) async {
    final url = baseUrlGetMovieVideoTrailer.replaceAll(
      '{movie_id}',
      id.toString(),
    );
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
