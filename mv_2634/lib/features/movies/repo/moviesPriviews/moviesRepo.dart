import '../../models/moviesPreviews.dart';

abstract class MovieRepo {
  Future<List<Movie>?> loadMovies(int page);
  Future<List<Movie>?> searchMovie(String query, int page);
}
