import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';

import '../../../../core/constant/variable_environment.dart';
import '../../../../core/theme/theme.dart';
import '../../models/movie_preview_model.dart';
import '../common/media_poster.dart';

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

    final cardWidth = getValueForScreenType(
      context: context,
      mobile: 122.0,
      tablet: 160.0,
    );
    final cardHeight = cardWidth * 1.375;
    final titleFontSize = getValueForScreenType(
      context: context,
      mobile: 13.0,
      tablet: 19.0,
    );
    final yearFontSize = getValueForScreenType(
      context: context,
      mobile: 12.0,
      tablet: 18.0,
    );
    final spacing1 = getValueForScreenType(
      context: context,
      mobile: 8.0,
      tablet: 10.0,
    );
    final spacing2 = getValueForScreenType(
      context: context,
      mobile: 2.0,
      tablet: 3.0,
    );

    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: cardWidth,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: SizedBox(
                height: cardHeight,
                width: cardWidth,
                child: MediaPoster(
                  imageUrl: posterUrl,
                  width: cardWidth,
                  height: cardHeight,
                  borderRadius: 12,
                  placeholderIconSize: getValueForScreenType(
                    context: context,
                    mobile: 34.0,
                    tablet: 44.0,
                  ),
                  placeholderColor: const Color(0xFFE0E0E0),
                ),
              ),
            ),
            SizedBox(height: spacing1),
            Text(
              movie.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style:
                  Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: titleFontSize,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textBlackColor,
                  ) ??
                  TextStyle(
                    fontSize: titleFontSize,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textBlackColor,
                  ),
            ),
            SizedBox(height: spacing2),
            Text(
              year,
              style:
                  Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: yearFontSize,
                    color: const Color(0xFF7F7162),
                    fontWeight: FontWeight.w600,
                  ) ??
                  TextStyle(
                    fontSize: yearFontSize,
                    color: const Color(0xFF7F7162),
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
