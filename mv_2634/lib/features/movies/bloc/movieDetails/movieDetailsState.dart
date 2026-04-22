import 'package:equatable/equatable.dart';

import '../../models/moviesDetails.dart';
import '../../models/moviesPreviews.dart';

abstract class MovieDetailsState extends Equatable {
  const MovieDetailsState();

  @override
  List<Object?> get props => [];
}

class MovieDetailsInitial extends MovieDetailsState {}

class MovieDetailsLoading extends MovieDetailsState {}

class MovieDetailsLoaded extends MovieDetailsState {
  final MovieDetail movieDetail;
  final List<Movie> similarMovies;

  const MovieDetailsLoaded({
    required this.movieDetail,
    required this.similarMovies,
  });

  MovieDetailsLoaded copyWith({
    MovieDetail? movieDetail,
    List<Movie>? similarMovies,
  }) {
    return MovieDetailsLoaded(
      movieDetail: movieDetail ?? this.movieDetail,
      similarMovies: similarMovies ?? this.similarMovies,
    );
  }

  @override
  List<Object?> get props => [movieDetail, similarMovies];
}

class MovieDetailsError extends MovieDetailsState {
  final String message;

  const MovieDetailsError({required this.message});

  @override
  List<Object?> get props => [message];
}
