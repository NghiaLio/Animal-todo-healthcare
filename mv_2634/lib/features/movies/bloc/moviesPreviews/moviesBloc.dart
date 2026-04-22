import 'package:flutter_bloc/flutter_bloc.dart';
import '../../models/moviesPreviews.dart';
import '../../repo/moviesPriviews/moviesRepo.dart';
import 'moviesEvent.dart';
import 'moviesState.dart';

class MoviesBloc extends Bloc<MoviesEvent, MoviesState> {
  final MovieRepo movieRepo;

  MoviesBloc({required this.movieRepo}) : super(MoviesInitial()) {
    on<MoviesInitEvent>(_onInit);
    on<MoviesLoadMoreEvent>(_onLoadMore);
    on<MoviesSearchEvent>(_onSearch);
    on<MoviesClearSearchEvent>(_onClearSearch);
    on<MoviesRetryEvent>(_onRetry);
    on<MoviesUpdateFilterEvent>(_onUpdateFilter);
    on<MoviesClearFilterEvent>(_onClearFilter);
  }

  // ── Internal state ──────────────────────────────────────────────────────────
  final Map<int, Movie> _cache = {};
  int _page = 1;
  String _keyword = '';
  bool _isLoading = false;
  int _requestSequence = 0;
  FilterMovie _filter = const FilterMovie();

  // ── Helpers ─────────────────────────────────────────────────────────────────

  List<Movie> _applyAll() {
    var movies = _cache.values.toList();

    if (_filter.minRating != null) {
      movies =
          movies.where((m) => m.voteAverage >= _filter.minRating!).toList();
    }
    if (_filter.maxRating != null) {
      movies =
          movies.where((m) => m.voteAverage <= _filter.maxRating!).toList();
    }
    if (_filter.minYear != null) {
      movies = movies.where((m) {
        final year = _parseYear(m.releaseDate);
        return year != null && year >= _filter.minYear!;
      }).toList();
    }
    if (_filter.maxYear != null) {
      movies = movies.where((m) {
        final year = _parseYear(m.releaseDate);
        return year != null && year <= _filter.maxYear!;
      }).toList();
    }

    return movies;
  }

  int? _parseYear(String? releaseDate) {
    if (releaseDate == null || releaseDate.isEmpty) return null;
    return int.tryParse(releaseDate.substring(0, 4));
  }

  MoviesLoaded _buildLoaded({
    bool isLoadingMore = false,
    bool hasReachedMax = false,
  }) =>
      MoviesLoaded(
        movies: _applyAll(),
        activeFilter: _filter,
        isLoadingMore: isLoadingMore,
        hasReachedMax: hasReachedMax,
      );

  // ── Handlers ────────────────────────────────────────────────────────────────

  Future<void> _onInit(MoviesInitEvent event, Emitter<MoviesState> emit) async {
    if (state is MoviesInitial) {
      await _fetchPage(emit, isFirstPage: true);
    }
  }

  Future<void> _onLoadMore(
      MoviesLoadMoreEvent event, Emitter<MoviesState> emit) async {
    if (_isLoading) return;
    if (state is MoviesLoaded && (state as MoviesLoaded).hasReachedMax) return;
    await _fetchPage(emit, isFirstPage: false);
  }

  Future<void> _onSearch(
      MoviesSearchEvent event, Emitter<MoviesState> emit) async {
    if (event.query == _keyword) return;
    _keyword = event.query;
    _page = 1;
    _cache.clear();
    emit(MoviesLoading());
    await _fetchPage(emit, isFirstPage: true);
  }

  Future<void> _onClearSearch(
      MoviesClearSearchEvent event, Emitter<MoviesState> emit) async {
    _keyword = '';
    _page = 1;
    _cache.clear();
    emit(MoviesLoading());
    await _fetchPage(emit, isFirstPage: true);
  }

  Future<void> _onRetry(
      MoviesRetryEvent event, Emitter<MoviesState> emit) async {
    if (_isLoading) return;
    _page = 1;
    _cache.clear();
    emit(MoviesLoading());
    await _fetchPage(emit, isFirstPage: true);
  }

  void _onUpdateFilter(
      MoviesUpdateFilterEvent event, Emitter<MoviesState> emit) {
    if (_filter == event.newFilter) return;
    _filter = event.newFilter;
    if (_cache.isEmpty) return;
    emit(_buildLoaded());
  }

  void _onClearFilter(
      MoviesClearFilterEvent event, Emitter<MoviesState> emit) {
    _filter = const FilterMovie();
    if (_cache.isEmpty) return;
    emit(_buildLoaded());
  }

  // ── Private ──────────────────────────────────────────────────────────────────

  Future<void> _fetchPage(Emitter<MoviesState> emit,
      {required bool isFirstPage}) async {
    final requestId = ++_requestSequence;
    _isLoading = true;

    if (!isFirstPage && state is MoviesLoaded) {
      emit(_buildLoaded(isLoadingMore: true));
    }

    try {
      final results = _keyword.isEmpty
          ? await movieRepo.loadMovies(_page)
          : await movieRepo.searchMovie(_keyword, _page);

      if (requestId != _requestSequence) return;

      if (results == null) {
        if (isFirstPage) {
          emit(MoviesError(message: 'No data found'));
        } else if (state is MoviesLoaded) {
          emit(_buildLoaded(isLoadingMore: false));
        }
        return;
      }

      final bool hasReachedMax = results.isEmpty;

      for (final movie in results) {
        _cache[movie.id] = movie;
      }
      if (!hasReachedMax) _page++;

      emit(_buildLoaded(hasReachedMax: hasReachedMax));
    } catch (e) {
      if (requestId != _requestSequence) return;
      emit(MoviesError(message: e.toString()));
    } finally {
      if (requestId == _requestSequence) {
        _isLoading = false;
      }
    }
  }
}
