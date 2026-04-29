import '../../models/movie_detail_model.dart';
import '../../models/movie_preview_model.dart';

abstract class MovieDetailRepo {
  Future<MovieDetail?> getMovieDetail(int id, String type);
  Future<List<Movie>?> getSimilarMovies(int id, int page, String type);
  Future<String?> getMovieVideoTrailer(int id, String type);
}
