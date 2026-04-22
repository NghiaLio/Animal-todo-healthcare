import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class MoviePoster extends StatelessWidget {
  final String imageUrl;
  final double? width;
  final double? height;
  final double borderRadius;
  final double placeholderIconSize;
  final BoxFit fit;
  final Color placeholderColor;
  final Color shimmerBaseColor;
  final Color shimmerHighlightColor;

  const MoviePoster({
    super.key,
    required this.imageUrl,
    this.width,
    this.height,
    this.borderRadius = 10,
    this.placeholderIconSize = 36,
    this.fit = BoxFit.cover,
    this.placeholderColor = const Color(0xFFD4D4D4),
    this.shimmerBaseColor = const Color(0xFFE0E0E0),
    this.shimmerHighlightColor = const Color(0xFFF5F5F5),
  });

  @override
  Widget build(BuildContext context) {
    final child = imageUrl.isEmpty
        ? _placeholder()
        : CachedNetworkImage(
            imageUrl: imageUrl,
            fit: fit,
            width: width ?? double.infinity,
            height: height ?? double.infinity,
            placeholder: (_, __) => Shimmer.fromColors(
              baseColor: shimmerBaseColor,
              highlightColor: shimmerHighlightColor,
              child: Container(color: Colors.white),
            ),
            errorWidget: (_, __, ___) => _placeholder(),
          );

    final wrappedChild = width != null || height != null
        ? SizedBox(width: width, height: height, child: child)
        : child;

    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: wrappedChild,
    );
  }

  Widget _placeholder() {
    return Container(
      color: placeholderColor,
      child: Center(
        child: Icon(
          Icons.movie_rounded,
          color: Colors.grey[700],
          size: placeholderIconSize,
        ),
      ),
    );
  }
}
