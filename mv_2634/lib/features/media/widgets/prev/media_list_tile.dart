import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';
import '../../../../core/constant/variable_environment.dart';
import '../../../../core/theme/theme.dart';
import '../common/media_poster.dart';
import '../../models/movie_preview_model.dart';

class MediaListTile extends StatelessWidget {
  final Movie movie;
  final VoidCallback? onTap;

  const MediaListTile({super.key, required this.movie, this.onTap});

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
        padding: EdgeInsets.symmetric(
          horizontal: getValueForScreenType(
            context: context,
            mobile: 12.0,
            tablet: 16.0,
          ),
          vertical: getValueForScreenType(
            context: context,
            mobile: 10.0,
            tablet: 12.0,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _Poster(url: _posterUrl),
            SizedBox(
              width: getValueForScreenType(
                context: context,
                mobile: 12.0,
                tablet: 16.0,
              ),
            ),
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
    final posterWidth = getValueForScreenType(
      context: context,
      mobile: (screenWidth * 0.18).clamp(60.0, 84.0),
      tablet: 150.0,
    );
    final posterHeight = posterWidth * 1.5;

    return MediaPoster(
      imageUrl: url,
      width: posterWidth,
      height: posterHeight,
      borderRadius: 10,
      placeholderIconSize: getValueForScreenType(
        context: context,
        mobile: 28.0,
        tablet: 36.0,
      ),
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
    final titleFontSize = getValueForScreenType(
      context: context,
      mobile: 16.0,
      tablet: 24.0,
    );
    final ratingFontSize = getValueForScreenType(
      context: context,
      mobile: 14.0,
      tablet: 21.0,
    );
    final overviewFontSize = getValueForScreenType(
      context: context,
      mobile: 14.0,
      tablet: 21.0,
    );
    final spacing1 = getValueForScreenType(
      context: context,
      mobile: 6.0,
      tablet: 8.0,
    );
    final iconSize = getValueForScreenType(
      context: context,
      mobile: 20.0,
      tablet: 30.0,
    );
    final smallIconSize = getValueForScreenType(
      context: context,
      mobile: 18.0,
      tablet: 28.0,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          movie.name,
          maxLines: 2,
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
        SizedBox(height: spacing1),
        Row(
          children: [
            Icon(
              Icons.star_rounded,
              size: iconSize,
              color: const Color(0xFFF5C518),
            ),
            SizedBox(
              width: getValueForScreenType(
                context: context,
                mobile: 3.0,
                tablet: 4.0,
              ),
            ),
            Text(
              movie.voteAverage.toStringAsFixed(1),
              style:
                  Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: ratingFontSize,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textBlackColor,
                  ) ??
                  TextStyle(
                    fontSize: ratingFontSize,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textBlackColor,
                  ),
            ),
            if (year.isNotEmpty) ...[
              SizedBox(
                width: getValueForScreenType(
                  context: context,
                  mobile: 10.0,
                  tablet: 12.0,
                ),
              ),
              Icon(Icons.calendar_today_rounded, size: smallIconSize),
              SizedBox(
                width: getValueForScreenType(
                  context: context,
                  mobile: 3.0,
                  tablet: 4.0,
                ),
              ),
              Text(
                year,
                style:
                    Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: ratingFontSize,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textBlackColor,
                    ) ??
                    TextStyle(
                      fontSize: ratingFontSize,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textBlackColor,
                    ),
              ),
            ],
          ],
        ),
        SizedBox(height: spacing1),
        Text(
          movie.overview,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style:
              Theme.of(context).textTheme.bodySmall?.copyWith(
                fontSize: overviewFontSize,
                color: AppTheme.textBlackColor,
                height: 1.4,
              ) ??
              TextStyle(
                fontSize: overviewFontSize,
                color: AppTheme.textBlackColor,
                height: 1.4,
              ),
        ),
      ],
    );
  }
}
