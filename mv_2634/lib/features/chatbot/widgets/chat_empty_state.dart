import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';
import '../../../core/constant/assets_path.dart';
import '../../../core/theme/theme.dart';

class ChatEmptyState extends StatelessWidget {
  final List<String> suggestions;
  final void Function(String) onSuggestionTap;

  const ChatEmptyState({
    super.key,
    required this.suggestions,
    required this.onSuggestionTap,
  });

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = getValueForScreenType(
      context: context,
      mobile: 24.0,
      tablet: 32.0,
    );
    final containerSize = getValueForScreenType(
      context: context,
      mobile: 96.0,
      tablet: 120.0,
    );
    final titleFontSize = getValueForScreenType(
      context: context,
      mobile: 24.0,
      tablet: 36.0,
    );
    final subtitleFontSize = getValueForScreenType(
      context: context,
      mobile: 15.0,
      tablet: 22.0,
    );
    final spacing1 = getValueForScreenType(
      context: context,
      mobile: 20.0,
      tablet: 24.0,
    );
    final spacing2 = getValueForScreenType(
      context: context,
      mobile: 8.0,
      tablet: 12.0,
    );
    final spacing3 = getValueForScreenType(
      context: context,
      mobile: 32.0,
      tablet: 40.0,
    );
    final chipSpacing = getValueForScreenType(
      context: context,
      mobile: 10.0,
      tablet: 12.0,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: containerSize,
                    height: containerSize,
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor.withOpacity(0.12),
                      shape: BoxShape.circle,
                    ),
                    child: Image.asset(AssetsPath.poster1),
                  ),
                  SizedBox(height: spacing1),
                  Text(
                    'Hello! 👋',
                    style:
                        Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontSize: titleFontSize,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.textBlackColor,
                        ) ??
                        TextStyle(
                          fontSize: titleFontSize,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.textBlackColor,
                        ),
                  ),
                  SizedBox(height: spacing2),
                  Text(
                    'I am your AI pet care assistant.\nAsk me anything!',
                    textAlign: TextAlign.center,
                    style:
                        Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontSize: subtitleFontSize,
                          color: Colors.grey[600],
                          height: 1.5,
                        ) ??
                        TextStyle(
                          fontSize: subtitleFontSize,
                          color: Colors.grey[600],
                          height: 1.5,
                        ),
                  ),
                  SizedBox(height: spacing3),
                  Wrap(
                    spacing: chipSpacing,
                    runSpacing: chipSpacing,
                    alignment: WrapAlignment.center,
                    children: suggestions
                        .map(
                          (s) =>
                              SuggestionChip(label: s, onTap: onSuggestionTap),
                        )
                        .toList(),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class SuggestionChip extends StatelessWidget {
  final String label;
  final void Function(String) onTap;

  const SuggestionChip({super.key, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final chipFontSize = getValueForScreenType(
      context: context,
      mobile: 13.0,
      tablet: 20.0,
    );
    final chipPaddingHorizontal = getValueForScreenType(
      context: context,
      mobile: 14.0,
      tablet: 16.0,
    );
    final chipPaddingVertical = getValueForScreenType(
      context: context,
      mobile: 10.0,
      tablet: 12.0,
    );

    return GestureDetector(
      onTap: () => onTap(label),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: chipPaddingHorizontal,
          vertical: chipPaddingVertical,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppTheme.primaryColor.withOpacity(0.4)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Text(
          label,
          style:
              Theme.of(context).textTheme.bodySmall?.copyWith(
                fontSize: chipFontSize,
                fontWeight: FontWeight.w500,
                color: AppTheme.backgroundButtonColor,
              ) ??
              TextStyle(
                fontSize: chipFontSize,
                fontWeight: FontWeight.w500,
                color: AppTheme.backgroundButtonColor,
              ),
        ),
      ),
    );
  }
}
