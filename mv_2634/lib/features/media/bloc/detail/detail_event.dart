import 'package:equatable/equatable.dart';

abstract class MovieDetailsEvent extends Equatable {
  const MovieDetailsEvent();

  @override
  List<Object?> get props => [];
}

class MovieDetailsLoadRequested extends MovieDetailsEvent {
  final int movieId;
  final String movieType;

  const MovieDetailsLoadRequested(this.movieId, this.movieType);

  @override
  List<Object?> get props => [movieId, movieType];
}
