import 'package:flutter/material.dart';

import '../../../../core/constant/variable_environment.dart';
import '../../../../core/theme/theme.dart';
import '../../models/moviesPreviews.dart';
import '../common/movie_poster.dart';

class SimilarMovieCard extends StatelessWidget {
  final Movie movie;
  final VoidCallback onTap;

  const SimilarMovieCard({super.key, required this.movie, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final posterUrl = movie.posterPath == null || movie.posterPath!.isEmpty
        ? ''
        : '${VariableEnvironment.baseUrlImage}${movie.posterPath}';
    final year = movie.releaseDate != null && movie.releaseDate!.length >= 4
        ? movie.releaseDate!.substring(0, 4)
        : 'N/A';

    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 122,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: SizedBox(
                height: 168,
                width: 122,
                child: MoviePoster(
                  imageUrl: posterUrl,
                  width: 122,
                  height: 168,
                  borderRadius: 12,
                  placeholderIconSize: 34,
                  placeholderColor: const Color(0xFFE0E0E0),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              movie.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppTheme.textBlackColor,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              year,
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF7F7162),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
