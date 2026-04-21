import 'package:flutter/material.dart';

import '../../core/theme/theme.dart';

enum AppActionButtonIconPosition { leading, trailing }

enum AppActionButtonContentAlignment { left, center, right }

class AppActionButton extends StatelessWidget {
  const AppActionButton({
    super.key,
    required this.label,
    required this.onTap,
    this.icon,
    this.iconAsset,
    this.iconPosition = AppActionButtonIconPosition.trailing,
    this.width,
    this.padding,
    this.backgroundColor = AppTheme.backgroundButtonColor,
    this.foregroundColor = AppTheme.textWhiteColor,
    this.borderRadius = 24,
    this.border,
    this.shadow,
    this.textStyle,
    this.textSize,
    this.iconSize = 18,
    this.labelSpacing = 4,
    this.pinIconToEdge = true,
    this.contentAlignment = AppActionButtonContentAlignment.center,
  });

  final String label;
  final VoidCallback onTap;
  final IconData? icon;
  final String? iconAsset;
  final AppActionButtonIconPosition iconPosition;
  final double? width;
  final EdgeInsetsGeometry? padding;
  final Color backgroundColor;
  final Color foregroundColor;
  final double borderRadius;
  final BoxBorder? border;
  final List<BoxShadow>? shadow;
  final TextStyle? textStyle;
  final double? textSize;
  final double iconSize;
  final double labelSpacing;
  final bool pinIconToEdge;
  final AppActionButtonContentAlignment contentAlignment;

  bool get hasIcon => icon != null || iconAsset != null;

  Widget _buildLeadingOrTrailingIcon() {
    if (iconAsset != null) {
      return Image.asset(
        iconAsset!,
        width: iconSize,
        height: iconSize,
        fit: BoxFit.contain,
      );
    }

    return Icon(icon, color: foregroundColor, size: iconSize);
  }

  TextStyle? _resolvedTextStyle(BuildContext context) {
    final baseStyle =
        textStyle ??
        Theme.of(context).textTheme.bodyLarge?.copyWith(
          color: foregroundColor,
          fontWeight: FontWeight.w800,
        );

    if (textSize != null) {
      return baseStyle?.copyWith(fontSize: textSize);
    }

    return baseStyle;
  }

  Alignment _resolvedAlignment() {
    switch (contentAlignment) {
      case AppActionButtonContentAlignment.left:
        return Alignment.centerLeft;
      case AppActionButtonContentAlignment.right:
        return Alignment.centerRight;
      case AppActionButtonContentAlignment.center:
        return Alignment.center;
    }
  }

  MainAxisAlignment _resolvedMainAxisAlignment() {
    switch (contentAlignment) {
      case AppActionButtonContentAlignment.left:
        return MainAxisAlignment.start;
      case AppActionButtonContentAlignment.right:
        return MainAxisAlignment.end;
      case AppActionButtonContentAlignment.center:
        return MainAxisAlignment.center;
    }
  }

  @override
  Widget build(BuildContext context) {
    final content = hasIcon && pinIconToEdge
        ? Stack(
            children: [
              Align(
                alignment: _resolvedAlignment(),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: iconSize + (labelSpacing * 2) + 8,
                  ),
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: _resolvedTextStyle(context),
                  ),
                ),
              ),
              Align(
                alignment: iconPosition == AppActionButtonIconPosition.leading
                    ? Alignment.centerLeft
                    : Alignment.centerRight,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: labelSpacing),
                  child: _buildLeadingOrTrailingIcon(),
                ),
              ),
            ],
          )
        : Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: _resolvedMainAxisAlignment(),
            children: [
              if (hasIcon &&
                  iconPosition == AppActionButtonIconPosition.leading) ...[
                _buildLeadingOrTrailingIcon(),
                SizedBox(width: labelSpacing),
              ],
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: _resolvedTextStyle(context),
                ),
              ),
              if (hasIcon &&
                  iconPosition == AppActionButtonIconPosition.trailing) ...[
                SizedBox(width: labelSpacing),
                _buildLeadingOrTrailingIcon(),
              ],
            ],
          );

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        padding:
            padding ??
            const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(borderRadius),
          border: border,
          boxShadow: shadow,
        ),
        child: Center(child: content),
      ),
    );
  }
}
