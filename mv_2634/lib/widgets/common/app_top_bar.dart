import 'package:flutter/material.dart';

import '../../core/theme/theme.dart';
import 'custom_back_button.dart';

class AppTopBar extends StatelessWidget {
  const AppTopBar({
    super.key,
    required this.title,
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
        bottom: 12,
      ),
      child: Row(
        children: [
          CustomBackButton(size: leadingSlotWidth, onPressed: onBackPressed),
          Expanded(
            child: Text(
              title,
              textAlign: TextAlign.center,
              style:
                  titleStyle ??
                  Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: titleColor,
                    fontWeight: FontWeight.w800,
                  ),
            ),
          ),
          SizedBox(
            width: trailingSlotWidth,
            child: Align(alignment: Alignment.centerRight, child: action),
          ),
        ],
      ),
    );
  }
}
