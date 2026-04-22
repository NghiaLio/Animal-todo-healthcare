import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/theme/theme.dart';

class MovieDetailLoadingView extends StatelessWidget {
  const MovieDetailLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final headerHeight = (width * 0.56).clamp(190.0, 260.0);
    final thumbnailWidth = (width * 0.3).clamp(92.0, 116.0);
    final thumbnailHeight = thumbnailWidth * 1.3;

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
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              height: 18,
                              width: width * 0.45,
                              decoration: BorderRadius.circular(
                                4,
                              ).toBoxDecoration(),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              height: 18,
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
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  Container(
                    height: 13,
                    width: 180,
                    decoration: BorderRadius.circular(4).toBoxDecoration(),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    height: 13,
                    width: 140,
                    decoration: BorderRadius.circular(4).toBoxDecoration(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Action Button placeholder
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Container(
                height: 44,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Tab section mockup
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(
                  3,
                  (index) => Container(
                    height: 20,
                    width: 80,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Description/Content lines
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: List.generate(
                  5,
                  (index) => Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: Container(
                      height: 13,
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
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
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
              child: const Icon(
                Icons.wifi_off_rounded,
                size: 38,
                color: Color(0xFF999999),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF6A5D4E),
                height: 1.35,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: const Text('Retry'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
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
