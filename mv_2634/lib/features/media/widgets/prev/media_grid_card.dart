import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';
import '../../../../core/constant/variable_environment.dart';
import '../common/media_poster.dart';
import '../../models/movie_preview_model.dart';

class MediaGridCard extends StatelessWidget {
  final Movie movie;
  final VoidCallback? onTap;

  const MediaGridCard({super.key, required this.movie, this.onTap});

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
    final verticalSpacing1 = getValueForScreenType(
      context: context,
      mobile: 5.0,
      tablet: 8.0,
    );
    final verticalSpacing2 = getValueForScreenType(
      context: context,
      mobile: 2.0,
      tablet: 3.0,
    );
    final verticalSpacing3 = getValueForScreenType(
      context: context,
      mobile: 4.0,
      tablet: 6.0,
    );
    final iconSize = getValueForScreenType(
      context: context,
      mobile: 18.0,
      tablet: 30.0,
    );

    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: _PosterImage(url: _posterUrl)),
          SizedBox(height: verticalSpacing1),
          Text(
            movie.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
          ),
          SizedBox(height: verticalSpacing2),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.star_rounded,
                    size: iconSize,
                    color: const Color.fromARGB(255, 235, 228, 17),
                  ),
                  SizedBox(
                    width: getValueForScreenType(
                      context: context,
                      mobile: 2.0,
                      tablet: 3.0,
                    ),
                  ),
                  Text(
                    movie.voteAverage.toStringAsFixed(1),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: getValueForScreenType(
                        context: context,
                        mobile: 12,
                        tablet: 16,
                      ),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              if (_year.isNotEmpty) ...[
                SizedBox(
                  width: getValueForScreenType(
                    context: context,
                    mobile: 6.0,
                    tablet: 8.0,
                  ),
                ),
                Text(
                  _year,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: getValueForScreenType(
                      context: context,
                      mobile: 12,
                      tablet: 16,
                    ),
                  ),
                ),
              ],
            ],
          ),
          SizedBox(height: verticalSpacing3),
        ],
      ),
    );
  }
}

class _PosterImage extends StatelessWidget {
  final String url;
  const _PosterImage({required this.url});

  @override
  Widget build(BuildContext context) {
    return MediaPoster(
      imageUrl: url,
      borderRadius: 10,
      placeholderIconSize: 36,
      placeholderColor: const Color(0xFFE0E0E0),
    );
  }
}
