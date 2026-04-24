import 'package:equatable/equatable.dart';
import 'preview_state.dart';

abstract class MoviesEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class MoviesInitEvent extends MoviesEvent {}

class MoviesLoadMoreEvent extends MoviesEvent {}

class MoviesSearchEvent extends MoviesEvent {
  final String query;
  MoviesSearchEvent(this.query);

  @override
  List<Object?> get props => [query];
}

class MoviesClearSearchEvent extends MoviesEvent {}

class MoviesRetryEvent extends MoviesEvent {}

class MoviesUpdateFilterEvent extends MoviesEvent {
  final FilterMovie newFilter;
  MoviesUpdateFilterEvent(this.newFilter);

  @override
  List<Object?> get props => [newFilter];
}

class MoviesClearFilterEvent extends MoviesEvent {}

class MoviesChangeTypeEvent extends MoviesEvent {
  final String movieType;
  MoviesChangeTypeEvent(this.movieType);

  @override
  List<Object?> get props => [movieType];
}
