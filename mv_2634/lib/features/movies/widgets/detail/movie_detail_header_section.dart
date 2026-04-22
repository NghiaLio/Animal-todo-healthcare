import 'package:flutter/material.dart';
import '../../../../widgets/common/app_action_button.dart';

import '../../../../core/theme/theme.dart';
import '../common/movie_poster.dart';

class MovieDetailHeaderSection extends StatelessWidget {
  final String posterUrl;
  final String backdropUrl;
  final String title;
  final String year;
  final int runtime;
  final String genresText;
  final bool hasTrailer;
  final VoidCallback onPlayTrailer;

  const MovieDetailHeaderSection({
    super.key,
    required this.posterUrl,
    required this.backdropUrl,
    required this.title,
    required this.year,
    required this.runtime,
    required this.genresText,
    required this.hasTrailer,
    required this.onPlayTrailer,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final headerHeight = (width * 0.56).clamp(190.0, 260.0);
    final thumbnailWidth = (width * 0.3).clamp(92.0, 116.0);
    final thumbnailHeight = thumbnailWidth * 1.3;

    return Column(
      children: [
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.35, // Reduced height
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                top: 0, // Start from the top of the stack
                left: 25,
                right: 25,
                child: Container(
                  height: headerHeight,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: const Color(0xFF22303A),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: MoviePoster(
                      imageUrl: backdropUrl,
                      borderRadius: 20,
                      placeholderIconSize: 58,
                      placeholderColor: const Color(0xFF22303A),
                      shimmerBaseColor: const Color(0xFF4D5962),
                      shimmerHighlightColor: const Color(0xFF6A7680),
                    ),
                  ),
                ),
              ),
              Positioned(
                top:
                    headerHeight *
                    0.65, // Position relative to the new backdrop start
                left: 50,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      SizedBox(
                        width: thumbnailWidth,
                        height: thumbnailHeight,
                        child: MoviePoster(
                          imageUrl: posterUrl,
                          width: thumbnailWidth,
                          height: thumbnailHeight,
                          borderRadius: 14,
                          placeholderIconSize: 34,
                          placeholderColor: const Color(0xFFE0E0E0),
                        ),
                      ),
                      const SizedBox(width: 12),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.5,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: Text(
                            title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.textBlackColor,
                              height: 1.15,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 4.0),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SizedBox(
            width: double.infinity,
            height: MediaQuery.of(context).size.height * 0.05,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.calendar_today_rounded,
                      size: 14,
                      color: Color(0xFF8B7C6C),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      year,
                      style: const TextStyle(
                        color: Color(0xFF8B7C6C),
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Text('|', style: TextStyle(color: Color(0xFF9A8C7D))),
                    const SizedBox(width: 10),
                    const Icon(
                      Icons.schedule_rounded,
                      size: 14,
                      color: Color(0xFF8B7C6C),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      runtime > 0 ? '$runtime Minutes' : 'N/A',
                      style: const TextStyle(
                        color: Color(0xFF8B7C6C),
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.category_outlined,
                      size: 14,
                      color: Color(0xFF8B7C6C),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      genresText,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFF8B7C6C),
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: SizedBox(
            width: double.infinity,
            height: MediaQuery.of(context).size.height * 0.05,
            child: AppActionButton(
              label: hasTrailer ? 'Play trailer' : 'Trailer unavailable',
              onTap: onPlayTrailer,
              padding: const EdgeInsets.symmetric(vertical: 8),
            ),
          ),
        ),
      ],
    );
  }
}
