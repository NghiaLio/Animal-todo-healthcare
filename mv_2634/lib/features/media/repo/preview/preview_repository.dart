import '../../models/movie_preview_model.dart';

abstract class MovieRepo {
  Future<List<Movie>?> loadMovies(int page, String type);
  Future<List<Movie>?> searchMovie(String query, int page, String type);
}
