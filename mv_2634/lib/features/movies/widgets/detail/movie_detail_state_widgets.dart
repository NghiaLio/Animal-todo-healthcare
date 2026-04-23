import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/theme/theme.dart';

class MovieDetailLoadingView extends StatelessWidget {
  const MovieDetailLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final headerHeight = getValueForScreenType(
      context: context,
      mobile: (width * 0.56).clamp(190.0, 260.0),
      tablet: 300.0,
    );
    final thumbnailWidth = getValueForScreenType(
      context: context,
      mobile: (width * 0.3).clamp(92.0, 116.0),
      tablet: 140.0,
    );
    final thumbnailHeight = thumbnailWidth * 1.3;
    final spacing1 = getValueForScreenType(
      context: context,
      mobile: 12.0,
      tablet: 16.0,
    );
    final skeletonLineHeight = getValueForScreenType(
      context: context,
      mobile: 13.0,
      tablet: 15.0,
    );
    final tabSkeletonHeight = getValueForScreenType(
      context: context,
      mobile: 20.0,
      tablet: 24.0,
    );
    final actionButtonHeight = getValueForScreenType(
      context: context,
      mobile: 44.0,
      tablet: 52.0,
    );

    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      child: Shimmer.fromColors(
        baseColor: const Color(0xFFD1D1D1),
        highlightColor: const Color(0xFFEBEBEB),
        child: Column(
          children: [
            // Header Stack skeleton
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.4,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  // Backdrop placeholder
                  Positioned(
                    top: headerHeight * 0.4 + 20,
                    left: 25,
                    right: 25,
                    child: Container(
                      height: headerHeight,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: Colors.white,
                      ),
                    ),
                  ),
                  // Poster + Title area
                  Positioned(
                    top: headerHeight + 30,
                    left: 50,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Container(
                          width: thumbnailWidth,
                          height: thumbnailHeight,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(width: spacing1),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              height: skeletonLineHeight,
                              width: width * 0.45,
                              decoration: BorderRadius.circular(
                                4,
                              ).toBoxDecoration(),
                            ),
                            SizedBox(height: spacing1),
                            Container(
                              height: skeletonLineHeight,
                              width: width * 0.2,
                              decoration: BorderRadius.circular(
                                4,
                              ).toBoxDecoration(),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: MediaQuery.of(context).size.height * 0.08),
            // Meta info lines (Year | Runtime etc)
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: getValueForScreenType(
                  context: context,
                  mobile: 16.0,
                  tablet: 24.0,
                ),
              ),
              child: Column(
                children: [
                  Container(
                    height: skeletonLineHeight,
                    width: getValueForScreenType(
                      context: context,
                      mobile: 180.0,
                      tablet: 220.0,
                    ),
                    decoration: BorderRadius.circular(4).toBoxDecoration(),
                  ),
                  SizedBox(
                    height: getValueForScreenType(
                      context: context,
                      mobile: 10.0,
                      tablet: 12.0,
                    ),
                  ),
                  Container(
                    height: skeletonLineHeight,
                    width: getValueForScreenType(
                      context: context,
                      mobile: 140.0,
                      tablet: 180.0,
                    ),
                    decoration: BorderRadius.circular(4).toBoxDecoration(),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: getValueForScreenType(
                context: context,
                mobile: 16.0,
                tablet: 20.0,
              ),
            ),
            // Action Button placeholder
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: getValueForScreenType(
                  context: context,
                  mobile: 25.0,
                  tablet: 32.0,
                ),
              ),
              child: Container(
                height: actionButtonHeight,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.white,
                ),
              ),
            ),
            SizedBox(
              height: getValueForScreenType(
                context: context,
                mobile: 24.0,
                tablet: 32.0,
              ),
            ),
            // Tab section mockup
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: getValueForScreenType(
                  context: context,
                  mobile: 32.0,
                  tablet: 40.0,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(
                  3,
                  (index) => Container(
                    height: tabSkeletonHeight,
                    width: getValueForScreenType(
                      context: context,
                      mobile: 80.0,
                      tablet: 100.0,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: getValueForScreenType(
                context: context,
                mobile: 24.0,
                tablet: 32.0,
              ),
            ),
            // Description/Content lines
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: getValueForScreenType(
                  context: context,
                  mobile: 32.0,
                  tablet: 40.0,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: List.generate(
                  5,
                  (index) => Padding(
                    padding: EdgeInsets.only(
                      bottom: getValueForScreenType(
                        context: context,
                        mobile: 12.0,
                        tablet: 16.0,
                      ),
                    ),
                    child: Container(
                      height: skeletonLineHeight,
                      width: index == 4 ? width * 0.4 : double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

extension on BorderRadius {
  BoxDecoration toBoxDecoration() =>
      BoxDecoration(borderRadius: this, color: Colors.white);
}

class MovieDetailErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const MovieDetailErrorView({
    super.key,
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    final containerSize = getValueForScreenType(
      context: context,
      mobile: 80.0,
      tablet: 100.0,
    );
    final iconSize = getValueForScreenType(
      context: context,
      mobile: 38.0,
      tablet: 48.0,
    );
    final spacing1 = getValueForScreenType(
      context: context,
      mobile: 16.0,
      tablet: 20.0,
    );
    final spacing2 = getValueForScreenType(
      context: context,
      mobile: 20.0,
      tablet: 24.0,
    );
    final messageFontSize = getValueForScreenType(
      context: context,
      mobile: 14.0,
      tablet: 21.0,
    );
    final buttonPadding = getValueForScreenType(
      context: context,
      mobile: 12.0,
      tablet: 14.0,
    );
    final buttonHorizontalPadding = getValueForScreenType(
      context: context,
      mobile: 24.0,
      tablet: 32.0,
    );
    final buttonIconSize = getValueForScreenType(
      context: context,
      mobile: 18.0,
      tablet: 28.0,
    );

    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: buttonHorizontalPadding),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: containerSize,
              height: containerSize,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x14000000),
                    blurRadius: 12,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Icon(
                Icons.wifi_off_rounded,
                size: iconSize,
                color: const Color(0xFF999999),
              ),
            ),
            SizedBox(height: spacing1),
            Text(
              message,
              textAlign: TextAlign.center,
              style:
                  Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: messageFontSize,
                    color: const Color(0xFF6A5D4E),
                    height: 1.35,
                  ) ??
                  TextStyle(
                    fontSize: messageFontSize,
                    color: const Color(0xFF6A5D4E),
                    height: 1.35,
                  ),
            ),
            SizedBox(height: spacing2),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: Icon(Icons.refresh_rounded, size: buttonIconSize),
              label: Text(
                'Retry',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: messageFontSize,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryColor,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(
                  horizontal: buttonHorizontalPadding,
                  vertical: buttonPadding,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
