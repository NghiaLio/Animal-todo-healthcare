class MoodResponse {
  final String message;
  final String text;
  final int movieGenreId;
  final int tvGenreId;

  MoodResponse({
    required this.message,
    required this.text,
    required this.movieGenreId,
    required this.tvGenreId,
  });

  factory MoodResponse.fromJson(Map<String, dynamic> json) {
    final textValue = (json['text'] ?? json['moodText'])?.toString() ?? '';
    final movieId = _readInt(json['movie_genre_id'] ?? json['movieGenreId']);
    final tvId = _readInt(json['tv_genre_id'] ?? json['tvGenreId']);
    return MoodResponse(
      message: json['message']?.toString() ?? '',
      text: textValue,
      movieGenreId: movieId ?? 0,
      tvGenreId: tvId ?? 0,
    );
  }

  static int? _readInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value);
    return null;
  }
}
