import 'package:equatable/equatable.dart';

import '../../models/movie_detail_model.dart';
import '../../models/movie_preview_model.dart';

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
