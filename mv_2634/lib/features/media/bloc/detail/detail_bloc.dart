import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/movie_preview_model.dart';
import '../../repo/detail/detail_repository_impl.dart';
import '../../repo/detail/detail_repository.dart';
import 'detail_event.dart';
import 'detail_state.dart';

class MovieDetailBloc extends Bloc<MovieDetailsEvent, MovieDetailsState> {
  final MovieDetailRepo movieDetailRepo;
  static final Map<int, MovieDetailsLoaded> _movieDetailsCache = {};
  static final Map<int, DateTime> _movieDetailsCacheTime = {};
  static const int _maxCacheEntries = 40;
  static const Duration _cacheTtl = Duration(minutes: 2);

  MovieDetailBloc({MovieDetailRepo? repo})
    : movieDetailRepo = repo ?? MovieDetailImpl(),
      super(MovieDetailsInitial()) {
    on<MovieDetailsLoadRequested>(_onLoadRequested);
  }

  Future<void> _onLoadRequested(
    MovieDetailsLoadRequested event,
    Emitter<MovieDetailsState> emit,
  ) async {
    _removeExpiredCacheEntries();

    final cachedState = _movieDetailsCache[event.movieId];
    if (cachedState != null && _isCacheValid(event.movieId)) {
      emit(cachedState);
      return;
    }

    _movieDetailsCache.remove(event.movieId);
    _movieDetailsCacheTime.remove(event.movieId);

    emit(MovieDetailsLoading());

    try {
      final trailerFuture = movieDetailRepo
          .getMovieVideoTrailer(event.movieId, event.movieType)
          .catchError((_) => null);
      final detailFuture =
          movieDetailRepo.getMovieDetail(event.movieId, event.movieType);

      final results = await Future.wait<dynamic>([detailFuture, trailerFuture]);
      var movieDetail = results[0];
      final videoTrailer = results[1] as String?;

      if (movieDetail == null) {
        emit(const MovieDetailsError(message: 'Error'));
        return;
      }

      if (videoTrailer != null) {
        movieDetail = movieDetail.copyWith(keyVideo: videoTrailer);
      }

      final similarCache = <int, Movie>{};
      List<Movie>? similar;
      try {
        similar = await movieDetailRepo.getSimilarMovies(
          event.movieId,
          1,
          event.movieType,
        );
      } catch (_) {
        similar = null;
      }

      if (similar != null) {
        for (final movie in similar) {
          similarCache[movie.id] = movie;
        }
      }

      final loadedState = MovieDetailsLoaded(
        movieDetail: movieDetail,
        similarMovies: similarCache.values.toList(),
      );

      _movieDetailsCache[event.movieId] = loadedState;
      _movieDetailsCacheTime[event.movieId] = DateTime.now();
      if (_movieDetailsCache.length > _maxCacheEntries) {
        final oldestKey = _movieDetailsCache.keys.first;
        _movieDetailsCache.remove(oldestKey);
        _movieDetailsCacheTime.remove(oldestKey);
      }

      emit(loadedState);
    } catch (e) {
      emit(MovieDetailsError(message: 'Error: $e'));
    }
  }

  bool _isCacheValid(int movieId) {
    final cachedAt = _movieDetailsCacheTime[movieId];
    if (cachedAt == null) {
      return false;
    }
    return DateTime.now().difference(cachedAt) <= _cacheTtl;
  }

  void _removeExpiredCacheEntries() {
    final now = DateTime.now();
    final expiredKeys = _movieDetailsCacheTime.entries
        .where((entry) => now.difference(entry.value) > _cacheTtl)
        .map((entry) => entry.key)
        .toList();

    for (final key in expiredKeys) {
      _movieDetailsCache.remove(key);
      _movieDetailsCacheTime.remove(key);
    }
  }
}
