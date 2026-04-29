import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';
import '../../../../widgets/common/app_action_button.dart';

import '../../../../core/theme/theme.dart';
import '../common/media_poster.dart';

class MediaDetailHeaderSection extends StatelessWidget {
  final String posterUrl;
  final String backdropUrl;
  final String title;
  final String year;
  final int runtime;
  final String genresText;
  final bool hasTrailer;
  final VoidCallback onPlayTrailer;

  const MediaDetailHeaderSection({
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
    final height = MediaQuery.of(context).size.height;
    final isTablet = width > 600;

    final headerHeight = getValueForScreenType(
      context: context,
      mobile: (width * 0.56).clamp(190.0, 260.0),
      tablet: height * 0.3,
    );
    final thumbnailWidth = getValueForScreenType(
      context: context,
      mobile: (width * 0.3).clamp(92.0, 116.0),
      tablet: height * 0.15,
    );
    final thumbnailHeight = thumbnailWidth * 1.3;
    final titleFontSize = getValueForScreenType(
      context: context,
      mobile: 20.0,
      tablet: 30.0,
    );
    final metadataFontSize = getValueForScreenType(
      context: context,
      mobile: 13.0,
      tablet: 18.0,
    );
    final metadataIconSize = getValueForScreenType(
      context: context,
      mobile: 14.0,
      tablet: 20.0,
    );

    return Column(
      children: [
        SizedBox(
          height: height * 0.35,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                top: 0,
                left: getValueForScreenType(
                  context: context,
                  mobile: 25.0,
                  tablet: 40.0,
                ),
                right: getValueForScreenType(
                  context: context,
                  mobile: 25.0,
                  tablet: 40.0,
                ),
                child: Container(
                  height: headerHeight,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: const Color(0xFF22303A),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: MediaPoster(
                      imageUrl: backdropUrl,
                      borderRadius: 20,
                      placeholderIconSize: getValueForScreenType(
                        context: context,
                        mobile: 58.0,
                        tablet: 72.0,
                      ),
                      placeholderColor: const Color(0xFF22303A),
                      shimmerBaseColor: const Color(0xFF4D5962),
                      shimmerHighlightColor: const Color(0xFF6A7680),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: headerHeight * 0.65,
                left: getValueForScreenType(
                  context: context,
                  mobile: 50.0,
                  tablet: 60.0,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      SizedBox(
                        width: thumbnailWidth,
                        height: thumbnailHeight,
                        child: MediaPoster(
                          imageUrl: posterUrl,
                          width: thumbnailWidth,
                          height: thumbnailHeight,
                          borderRadius: 14,
                          placeholderIconSize: getValueForScreenType(
                            context: context,
                            mobile: 34.0,
                            tablet: 44.0,
                          ),
                          placeholderColor: const Color(0xFFE0E0E0),
                        ),
                      ),
                      SizedBox(
                        width: getValueForScreenType(
                          context: context,
                          mobile: 12.0,
                          tablet: 16.0,
                        ),
                      ),
                      SizedBox(
                        width: width * (isTablet ? 0.4 : 0.5),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: getValueForScreenType(
                              context: context,
                              mobile: 8.0,
                              tablet: 12.0,
                            ),
                          ),
                          child: Text(
                            title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style:
                                Theme.of(
                                  context,
                                ).textTheme.headlineSmall?.copyWith(
                                  fontSize: titleFontSize,
                                  fontWeight: FontWeight.w700,
                                  color: AppTheme.textBlackColor,
                                  height: 1.15,
                                ) ??
                                TextStyle(
                                  fontSize: titleFontSize,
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
        SizedBox(
          height: getValueForScreenType(
            context: context,
            mobile: 4.0,
            tablet: height * 0.06,
          ),
        ),
        SizedBox(
          width: double.infinity,
          height: height * (isTablet ? 0.08 : 0.05),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (year.isNotEmpty) ...[
                    Icon(
                      Icons.calendar_today_rounded,
                      size: metadataIconSize,
                      color: const Color(0xFF8B7C6C),
                    ),
                    SizedBox(
                      width: getValueForScreenType(
                        context: context,
                        mobile: 4.0,
                        tablet: 6.0,
                      ),
                    ),
                    Text(
                      year,
                      style:
                          Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: const Color(0xFF8B7C6C),
                            fontSize: metadataFontSize,
                            fontWeight: FontWeight.w600,
                          ) ??
                          TextStyle(
                            color: const Color(0xFF8B7C6C),
                            fontSize: metadataFontSize,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    SizedBox(
                      width: getValueForScreenType(
                        context: context,
                        mobile: 10.0,
                        tablet: 12.0,
                      ),
                    ),
                    Text(
                      '|',
                      style:
                          Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: const Color(0xFF9A8C7D),
                          ) ??
                          const TextStyle(color: Color(0xFF9A8C7D)),
                    ),
                    SizedBox(
                      width: getValueForScreenType(
                        context: context,
                        mobile: 10.0,
                        tablet: 12.0,
                      ),
                    ),
                  ],
                  Icon(
                    Icons.schedule_rounded,
                    size: metadataIconSize,
                    color: const Color(0xFF8B7C6C),
                  ),
                  SizedBox(
                    width: getValueForScreenType(
                      context: context,
                      mobile: 4.0,
                      tablet: 6.0,
                    ),
                  ),
                  Text(
                    runtime > 0 ? '$runtime Minutes' : 'N/A',
                    style:
                        Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: const Color(0xFF8B7C6C),
                          fontSize: metadataFontSize,
                          fontWeight: FontWeight.w600,
                        ) ??
                        TextStyle(
                          color: const Color(0xFF8B7C6C),
                          fontSize: metadataFontSize,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.category_outlined,
                    size: metadataIconSize,
                    color: const Color(0xFF8B7C6C),
                  ),
                  SizedBox(
                    width: getValueForScreenType(
                      context: context,
                      mobile: 4.0,
                      tablet: 6.0,
                    ),
                  ),
                  Text(
                    genresText,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style:
                        Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: const Color(0xFF8B7C6C),
                          fontSize: metadataFontSize,
                          fontWeight: FontWeight.w600,
                        ) ??
                        TextStyle(
                          color: const Color(0xFF8B7C6C),
                          fontSize: metadataFontSize,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ],
              ),
            ],
          ),
        ),
        // SizedBox(
        //   height: getValueForScreenType(
        //     context: context,
        //     mobile: 14.0,
        //     tablet: 20.0,
        //   ),
        // ),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: getValueForScreenType(
              context: context,
              mobile: 25.0,
              tablet: 40.0,
            ),
          ),
          child: IgnorePointer(
            ignoring: !hasTrailer,
            child: Opacity(
              opacity: hasTrailer ? 1.0 : 0.5,
              child: SizedBox(
                width: double.infinity,
                height: height * (isTablet ? 0.065 : 0.05),
                child: AppActionButton(
                  label: 'Play trailer',
                  onTap: onPlayTrailer,
                  padding: EdgeInsets.symmetric(
                    vertical: getValueForScreenType(
                      context: context,
                      mobile: 8.0,
                      tablet: 12.0,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
