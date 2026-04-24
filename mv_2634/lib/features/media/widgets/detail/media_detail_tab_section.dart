import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';

import '../../../../core/theme/theme.dart';

class MediaDetailTabSection extends StatelessWidget {
  final int selectedTab;
  final ValueChanged<int> onChanged;

  const MediaDetailTabSection({
    super.key,
    required this.selectedTab,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final tabs = ['About Movie', 'Cast', 'Similars'];
    final tabFontSize = getValueForScreenType(
      context: context,
      mobile: 14.0,
      tablet: 21.0,
    );
    final spacing = getValueForScreenType(
      context: context,
      mobile: 8.0,
      tablet: 10.0,
    );
    final underlineHeight = getValueForScreenType(
      context: context,
      mobile: 4.0,
      tablet: 5.0,
    );
    final tabPadding = getValueForScreenType(
      context: context,
      mobile: 22.0,
      tablet: 28.0,
    );

    return Padding(
      padding: EdgeInsets.fromLTRB(
        getValueForScreenType(context: context, mobile: 16.0, tablet: 20.0),
        getValueForScreenType(context: context, mobile: 18.0, tablet: 24.0),
        getValueForScreenType(context: context, mobile: 16.0, tablet: 20.0),
        0,
      ),
      child: Row(
        children: List.generate(tabs.length, (index) {
          final isSelected = selectedTab == index;
          final tabTextStyle =
              Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontSize: tabFontSize,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected
                    ? AppTheme.textBlackColor
                    : AppTheme.backgroundButtonColor,
              );

          // Calculate text width for animated underline
          final textPainter = TextPainter(
            text: TextSpan(text: tabs[index], style: tabTextStyle),
            maxLines: 1,
            textDirection: TextDirection.ltr,
          )..layout();
          final textWidth = textPainter.width;

          return Padding(
            padding: EdgeInsets.only(right: tabPadding),
            child: GestureDetector(
              onTap: () => onChanged(index),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(tabs[index], style: tabTextStyle),
                  SizedBox(height: spacing),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    height: underlineHeight,
                    width: isSelected ? textWidth : 0,
                    decoration: BoxDecoration(
                      color: AppTheme.backgroundButtonColor,
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
