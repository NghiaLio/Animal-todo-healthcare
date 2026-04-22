import 'package:equatable/equatable.dart';

abstract class MovieDetailsEvent extends Equatable {
  const MovieDetailsEvent();

  @override
  List<Object?> get props => [];
}

class MovieDetailsLoadRequested extends MovieDetailsEvent {
  final int movieId;

  const MovieDetailsLoadRequested(this.movieId);

  @override
  List<Object?> get props => [movieId];
}
