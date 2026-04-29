import 'package:equatable/equatable.dart';
import '../../models/movie_preview_model.dart';

// ── FilterMovie ──────────────────────────────────────────────────────────────

class FilterMovie extends Equatable {
  final double? minRating;
  final double? maxRating;
  final int? minYear;
  final int? maxYear;

  const FilterMovie({
    this.minRating,
    this.maxRating,
    this.minYear,
    this.maxYear,
  });

  bool get isActive =>
      minRating != null ||
      maxRating != null ||
      minYear != null ||
      maxYear != null;

  FilterMovie copyWith({
    double? minRating,
    double? maxRating,
    int? minYear,
    int? maxYear,
    bool clearMinRating = false,
    bool clearMaxRating = false,
    bool clearMinYear = false,
    bool clearMaxYear = false,
  }) {
    return FilterMovie(
      minRating: clearMinRating ? null : (minRating ?? this.minRating),
      maxRating: clearMaxRating ? null : (maxRating ?? this.maxRating),
      minYear: clearMinYear ? null : (minYear ?? this.minYear),
      maxYear: clearMaxYear ? null : (maxYear ?? this.maxYear),
    );
  }

  @override
  List<Object?> get props => [minRating, maxRating, minYear, maxYear];
}

// ── States ───────────────────────────────────────────────────────────────────

abstract class MoviesState extends Equatable {
  @override
  List<Object?> get props => [];
}

class MoviesInitial extends MoviesState {}

class MoviesLoading extends MoviesState {}

class MoviesLoaded extends MoviesState {
  final List<Movie> movies;
  final FilterMovie activeFilter;
  final bool isLoadingMore;
  final bool hasReachedMax;

  MoviesLoaded({
    required this.movies,
    required this.activeFilter,
    this.isLoadingMore = false,
    this.hasReachedMax = false,
  });

  MoviesLoaded copyWith({
    List<Movie>? movies,
    FilterMovie? activeFilter,
    bool? isLoadingMore,
    bool? hasReachedMax,
  }) {
    return MoviesLoaded(
      movies: movies ?? this.movies,
      activeFilter: activeFilter ?? this.activeFilter,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
    );
  }

  @override
  List<Object?> get props => [
    movies,
    activeFilter,
    isLoadingMore,
    hasReachedMax,
  ];
}

class MoviesError extends MoviesState {
  final String message;
  MoviesError({required this.message});

  @override
  List<Object?> get props => [message];
}
