import 'package:flutter/material.dart';
import '../../../../core/constant/variable_environment.dart';
import '../../../../core/theme/theme.dart';
import '../common/movie_poster.dart';
import '../../models/moviesPreviews.dart';

class MovieListTile extends StatelessWidget {
  final Movie movie;
  final VoidCallback? onTap;

  const MovieListTile({super.key, required this.movie, this.onTap});

  String get _posterUrl {
    final base = VariableEnvironment.baseUrlImage;
    final path = movie.posterPath;
    if (path == null || path.isEmpty) return '';
    return '$base$path';
  }

  String get _year {
    final d = movie.releaseDate;
    if (d == null || d.length < 4) return '';
    return d.substring(0, 4);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: Colors.transparent,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          children: [
            _Poster(url: _posterUrl),
            const SizedBox(width: 12),
            Expanded(
              child: _Info(movie: movie, year: _year),
            ),
          ],
        ),
      ),
    );
  }
}

class _Poster extends StatelessWidget {
  final String url;
  const _Poster({required this.url});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final posterWidth = (screenWidth * 0.18).clamp(60.0, 84.0);
    final posterHeight = posterWidth * 1.5;

    return MoviePoster(
      imageUrl: url,
      width: posterWidth,
      height: posterHeight,
      borderRadius: 10,
      placeholderIconSize: 28,
      placeholderColor: const Color(0xFFE0E0E0),
    );
  }
}

class _Info extends StatelessWidget {
  final Movie movie;
  final String year;
  const _Info({required this.movie, required this.year});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          movie.name,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: AppTheme.textBlackColor,
          ),
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            const Icon(Icons.star_rounded, size: 15, color: Color(0xFFF5C518)),
            const SizedBox(width: 3),
            Text(
              movie.voteAverage.toStringAsFixed(1),
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppTheme.textBlackColor,
              ),
            ),
            if (year.isNotEmpty) ...[
              const SizedBox(width: 10),
              const Icon(Icons.calendar_today_rounded, size: 11),
              const SizedBox(width: 3),
              Text(
                year,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textBlackColor,
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 6),
        Text(
          movie.overview,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 11,
            color: AppTheme.textBlackColor,
            height: 1.4,
          ),
        ),
      ],
    );
  }
}
