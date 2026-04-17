import 'package:flutter/material.dart';

import '../../core/theme/theme.dart';

enum AppActionButtonIconPosition { leading, trailing }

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

  @override
  Widget build(BuildContext context) {
    final content = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (hasIcon && iconPosition == AppActionButtonIconPosition.leading) ...[
          _buildLeadingOrTrailingIcon(),
          SizedBox(width: labelSpacing),
        ],
        Text(label, style: _resolvedTextStyle(context)),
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
