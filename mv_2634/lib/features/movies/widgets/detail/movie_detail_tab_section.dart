import 'package:flutter/material.dart';

import '../../../../core/theme/theme.dart';

class MovieDetailTabSection extends StatelessWidget {
  final int selectedTab;
  final ValueChanged<int> onChanged;

  const MovieDetailTabSection({
    super.key,
    required this.selectedTab,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final tabs = ['About Movie', 'Cast', 'Similars'];

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 0),
      child: Row(
        children: List.generate(tabs.length, (index) {
          final isSelected = selectedTab == index;

          // Calculate text width to match AnimatedContainer width
          final textStyle = TextStyle(
            fontSize: 14,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
          );
          final textPainter = TextPainter(
            text: TextSpan(text: tabs[index], style: textStyle),
            maxLines: 1,
            textDirection: TextDirection.ltr,
          )..layout();
          final textWidth = textPainter.width;

          return Padding(
            padding: const EdgeInsets.only(right: 22),
            child: GestureDetector(
              onTap: () => onChanged(index),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tabs[index],
                    style: textStyle.copyWith(
                      color: isSelected
                          ? AppTheme.textBlackColor
                          : AppTheme.backgroundButtonColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    height: 4,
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
