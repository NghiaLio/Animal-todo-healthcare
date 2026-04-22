import 'package:flutter/material.dart';
import '../../../../core/constant/variable_environment.dart';
import '../../../../core/theme/theme.dart';
import '../common/movie_poster.dart';
import '../../models/moviesPreviews.dart';

class MovieGridCard extends StatelessWidget {
  final Movie movie;
  final VoidCallback? onTap;

  const MovieGridCard({super.key, required this.movie, this.onTap});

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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: _PosterImage(url: _posterUrl)),
          const SizedBox(height: 5),
          Text(
            movie.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: AppTheme.textBlackColor,
            ),
          ),
          const SizedBox(height: 2),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.star_rounded,
                    size: 15,
                    color: Color.fromARGB(255, 235, 228, 17),
                  ),
                  const SizedBox(width: 2),
                  Text(
                    movie.voteAverage.toStringAsFixed(1),
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textBlackColor,
                    ),
                  ),
                ],
              ),
              if (_year.isNotEmpty) ...[
                const SizedBox(width: 6),
                Text(
                  _year,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppTheme.textBlackColor,
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 4),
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
    return MoviePoster(
      imageUrl: url,
      borderRadius: 10,
      placeholderIconSize: 36,
      placeholderColor: const Color(0xFFE0E0E0),
    );
  }
}
