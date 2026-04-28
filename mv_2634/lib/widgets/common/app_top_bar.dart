import 'package:flutter/material.dart';

import '../../core/theme/theme.dart';
import 'custom_back_button.dart';

class AppTopBar extends StatelessWidget {
  const AppTopBar({
    super.key,
    required this.title,
    this.leading,
    this.action,
    this.onBackPressed,
    this.backgroundColor = AppTheme.primaryColor,
    this.titleColor = AppTheme.textWhiteColor,
    this.horizontalPaddingFactor = 0.03,
    this.verticalPaddingFactor = 0.06,
    this.leadingSlotFactor = 0.1,
    this.actionSlotFactor,
    this.titleStyle,
  });

  final String title;
  final Widget? action;
  final Widget? leading;
  final VoidCallback? onBackPressed;
  final Color backgroundColor;
  final Color titleColor;
  final double horizontalPaddingFactor;
  final double verticalPaddingFactor;
  final double leadingSlotFactor;
  final double? actionSlotFactor;
  final TextStyle? titleStyle;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final leadingSlotWidth = screenWidth * leadingSlotFactor;
    final trailingSlotWidth =
        screenWidth * (actionSlotFactor ?? leadingSlotFactor);

    return Container(
      width: double.infinity,
      color: backgroundColor,
      padding: EdgeInsets.only(
        left: screenWidth * horizontalPaddingFactor,
        right: screenWidth * horizontalPaddingFactor,
        top: screenHeight * verticalPaddingFactor,
        bottom: 6,
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: leading ?? CustomBackButton(
              size: leadingSlotWidth,
              onPressed: onBackPressed,
            ),
          ),
          Text(
            title,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style:
                titleStyle ??
                Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: titleColor,
                  fontWeight: FontWeight.w800,
                ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: SizedBox(
              width: trailingSlotWidth,
              child: Align(alignment: Alignment.centerRight, child: action),
            ),
          ),
        ],
      ),
    );
  }
}
