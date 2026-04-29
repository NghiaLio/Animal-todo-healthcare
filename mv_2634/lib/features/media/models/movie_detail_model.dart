import 'package:equatable/equatable.dart';
import 'package:intl/intl.dart';

class MovieDetail extends Equatable {
  final int id;
  final String name;
  final String overview;

  final String? posterPath;
  final String? backdropPath;
  final String? releaseDate;

  final List<int> runtimeList; // phút / episode
  final int durationFallback;

  final String originalLanguage;
  final List<String> genres;

  final String? keyVideo;

  final List<CreditCast> creditCast;

  const MovieDetail({
    required this.id,
    required this.name,
    required this.overview,
    this.posterPath,
    this.backdropPath,
    this.releaseDate,
    required this.runtimeList,
    required this.durationFallback,
    required this.originalLanguage,
    required this.genres,
    this.keyVideo,
    this.creditCast = const [],
  });

  MovieDetail copyWith({
    int? id,
    String? name,
    String? overview,
    String? posterPath,
    String? backdropPath,
    String? releaseDate,
    List<int>? runtimeList,
    int? durationFallback,
    String? originalLanguage,
    List<String>? genres,
    String? keyVideo,
    List<CreditCast>? creditCast,
  }) {
    return MovieDetail(
      id: id ?? this.id,
      name: name ?? this.name,
      overview: overview ?? this.overview,
      posterPath: posterPath ?? this.posterPath,
      backdropPath: backdropPath ?? this.backdropPath,
      releaseDate: releaseDate ?? this.releaseDate,
      runtimeList: runtimeList ?? this.runtimeList,
      durationFallback: durationFallback ?? this.durationFallback,
      originalLanguage: originalLanguage ?? this.originalLanguage,
      genres: genres ?? this.genres,
      keyVideo: keyVideo ?? this.keyVideo,
      creditCast: creditCast ?? this.creditCast,
    );
  }

  factory MovieDetail.fromJson(Map<String, dynamic> json) {
    final runtime = (json['runtime'] ?? 0) as int;
    final episodeRunTime = (json['episode_run_time'] as List?)?.cast<int>() ?? [];

    return MovieDetail(
      id: json['id'],
      name: json['title'] ?? json['name'] ?? '',
      overview: json['overview'] ?? '',
      posterPath: json['poster_path'],
      backdropPath: json['backdrop_path'],
      releaseDate: json['release_date'] ?? json['first_air_date'],

      runtimeList: runtime > 0 ? [runtime] : episodeRunTime,

      durationFallback: 1,

      originalLanguage: json['original_language'] ?? '',

      genres: (json['genres'] as List? ?? [])
          .map((g) => g['name'] as String)
          .toList(),

      creditCast: (json['credits']['cast'] as List? ?? [])
          .map((c) => CreditCast.fromJson(c))
          .toList(),
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    overview,
    posterPath,
    backdropPath,
    releaseDate,
    runtimeList,
    durationFallback,
    originalLanguage,
    genres,
    keyVideo,
    creditCast,
  ];

  int getEpisodeRuntime() {
    if (runtimeList.isEmpty) return 0;
    return runtimeList.first;
  }

  int getTotalRuntime() {
    final runtime = getEpisodeRuntime();
    return runtime * durationFallback;
  }

  String getGenres() {
    return genres.join(', ');
  }

  // format first air date to dd/mm/yyyy
  String getFirstAirDate() {
    if (releaseDate == null || releaseDate!.isEmpty) return '';
    return DateFormat('dd/MM/yyyy').format(DateTime.parse(releaseDate!));
  }
}

class CreditCast extends Equatable {
  final String name;
  final String profilePath;
  final int order;

  const CreditCast({
    required this.name,
    required this.profilePath,
    required this.order,
  });

  factory CreditCast.fromJson(Map<String, dynamic> json) {
    return CreditCast(
      name: json['name'] ?? '',
      profilePath: json['profile_path'] ?? '',
      order: json['order'] ?? 0,
    );
  }

  @override
  List<Object?> get props => [
    name,
    profilePath,
    order,
  ];
}