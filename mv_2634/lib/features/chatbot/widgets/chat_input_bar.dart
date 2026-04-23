import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';
import '../../../core/theme/theme.dart';

class ChatInputBar extends StatelessWidget {
  final TextEditingController controller;
  final List<String> suggestions;
  final bool showSuggestions;
  final void Function(String) onSend;

  const ChatInputBar({
    super.key,
    required this.controller,
    required this.suggestions,
    required this.showSuggestions,
    required this.onSend,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showSuggestions)
            InlineSuggestions(suggestions: suggestions, onTap: onSend),
          InputRow(controller: controller, onSend: onSend),
        ],
      ),
    );
  }
}

// ── Inline horizontal suggestion chips ───────────────────────────────────────

class InlineSuggestions extends StatelessWidget {
  final List<String> suggestions;
  final void Function(String) onTap;

  const InlineSuggestions({
    super.key,
    required this.suggestions,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final height = getValueForScreenType(
      context: context,
      mobile: 44.0,
      tablet: 56.0,
    );
    final horizontalPadding = getValueForScreenType(
      context: context,
      mobile: 14.0,
      tablet: 20.0,
    );
    final verticalPadding = getValueForScreenType(
      context: context,
      mobile: 6.0,
      tablet: 8.0,
    );
    final spacing = getValueForScreenType(
      context: context,
      mobile: 8.0,
      tablet: 10.0,
    );
    final textFontSize = getValueForScreenType(
      context: context,
      mobile: 13.0,
      tablet: 20.0,
    );

    return SizedBox(
      height: height,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(
          horizontal: horizontalPadding,
          vertical: verticalPadding,
        ),
        itemCount: suggestions.length,
        separatorBuilder: (_, _) => SizedBox(width: spacing),
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () => onTap(suggestions[index]),
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: horizontalPadding,
                vertical: verticalPadding,
              ),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppTheme.primaryColor.withOpacity(0.3),
                ),
              ),
              child: Text(
                suggestions[index],
                style:
                    Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: textFontSize,
                      color: AppTheme.backgroundButtonColor,
                      fontWeight: FontWeight.w500,
                    ) ??
                    TextStyle(
                      fontSize: textFontSize,
                      color: AppTheme.backgroundButtonColor,
                      fontWeight: FontWeight.w500,
                    ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ── TextField + Send button row ───────────────────────────────────────────────

class InputRow extends StatelessWidget {
  final TextEditingController controller;
  final void Function(String) onSend;

  const InputRow({super.key, required this.controller, required this.onSend});

  @override
  Widget build(BuildContext context) {
    final paddingLeft = getValueForScreenType(
      context: context,
      mobile: 12.0,
      tablet: 16.0,
    );
    final paddingRight = getValueForScreenType(
      context: context,
      mobile: 12.0,
      tablet: 16.0,
    );
    final paddingTop = getValueForScreenType(
      context: context,
      mobile: 10.0,
      tablet: 12.0,
    );
    final paddingBottom = getValueForScreenType(
      context: context,
      mobile: 10.0,
      tablet: 12.0,
    );
    final textFieldFontSize = getValueForScreenType(
      context: context,
      mobile: 15.0,
      tablet: 22.0,
    );
    final hintFontSize = getValueForScreenType(
      context: context,
      mobile: 15.0,
      tablet: 22.0,
    );
    final contentPaddingHorizontal = getValueForScreenType(
      context: context,
      mobile: 18.0,
      tablet: 20.0,
    );
    final contentPaddingVertical = getValueForScreenType(
      context: context,
      mobile: 12.0,
      tablet: 14.0,
    );
    final spacing = getValueForScreenType(
      context: context,
      mobile: 10.0,
      tablet: 12.0,
    );
    final sendButtonSize = getValueForScreenType(
      context: context,
      mobile: MediaQuery.of(context).size.width * 0.11,
      tablet: MediaQuery.of(context).size.width * 0.08 - 5,
    );
    final sendIconSize = getValueForScreenType(
      context: context,
      mobile: 22.0,
      tablet: 32.0,
    );

    return Padding(
      padding: EdgeInsets.only(
        left: paddingLeft,
        right: paddingRight,
        top: paddingTop,
        bottom: MediaQuery.of(context).padding.bottom + paddingBottom,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Container(
              constraints: const BoxConstraints(maxHeight: 120),
              decoration: BoxDecoration(
                color: const Color(0xFFF2EDE8),
                borderRadius: BorderRadius.circular(24),
              ),
              child: TextField(
                controller: controller,
                maxLines: null,
                keyboardType: TextInputType.multiline,
                textCapitalization: TextCapitalization.sentences,
                style:
                    Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: textFieldFontSize,
                      color: AppTheme.textBlackColor,
                    ) ??
                    TextStyle(
                      fontSize: textFieldFontSize,
                      color: AppTheme.textBlackColor,
                    ),
                decoration: InputDecoration(
                  hintText: 'Ask about your pet...',
                  hintStyle: TextStyle(
                    color: Colors.grey[500],
                    fontSize: hintFontSize,
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: contentPaddingHorizontal,
                    vertical: contentPaddingVertical,
                  ),
                  border: InputBorder.none,
                ),
                onSubmitted: onSend,
              ),
            ),
          ),
          SizedBox(width: spacing),
          GestureDetector(
            onTap: () => onSend(controller.text),
            child: Container(
              width: sendButtonSize,
              height: sendButtonSize,
              decoration: const BoxDecoration(
                color: AppTheme.backgroundButtonColor,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.send_rounded,
                color: Colors.white,
                size: sendIconSize,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
