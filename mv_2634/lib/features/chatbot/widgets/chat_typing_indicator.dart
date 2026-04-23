import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';
import '../../../core/constant/assets_path.dart';
import '../../../core/theme/theme.dart';

/// Shows the animated three-dot typing indicator for the bot.
class ChatTypingIndicator extends StatelessWidget {
  const ChatTypingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    final avatarSize = getValueForScreenType(
      context: context,
      mobile: 32.0,
      tablet: 40.0,
    );
    final avatarMarginRight = getValueForScreenType(
      context: context,
      mobile: 8.0,
      tablet: 10.0,
    );
    final bubblePaddingHorizontal = getValueForScreenType(
      context: context,
      mobile: 18.0,
      tablet: 20.0,
    );
    final bubblePaddingVertical = getValueForScreenType(
      context: context,
      mobile: 14.0,
      tablet: 16.0,
    );
    final bubbleMarginVertical = getValueForScreenType(
      context: context,
      mobile: 4.0,
      tablet: 6.0,
    );

    return Align(
      alignment: Alignment.centerLeft,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            width: avatarSize,
            height: avatarSize,
            margin: EdgeInsets.only(right: avatarMarginRight, bottom: 4),
            decoration: const BoxDecoration(shape: BoxShape.circle),
            child: Image.asset(AssetsPath.poster1),
          ),
          Container(
            margin: EdgeInsets.symmetric(vertical: bubbleMarginVertical),
            padding: EdgeInsets.symmetric(
              horizontal: bubblePaddingHorizontal,
              vertical: bubblePaddingVertical,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(18),
                topRight: Radius.circular(18),
                bottomRight: Radius.circular(18),
                bottomLeft: Radius.circular(4),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const TypingDots(),
          ),
        ],
      ),
    );
  }
}

class TypingDots extends StatefulWidget {
  const TypingDots({super.key});

  @override
  State<TypingDots> createState() => _TypingDotsState();
}

class _TypingDotsState extends State<TypingDots>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dotSize = getValueForScreenType(
      context: context,
      mobile: 8.0,
      tablet: 10.0,
    );
    final dotSpacing = getValueForScreenType(
      context: context,
      mobile: 3.0,
      tablet: 4.0,
    );

    return AnimatedBuilder(
      animation: _controller,
      builder: (_, _) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (i) {
            final delay = i / 3;
            final value = (_controller.value - delay).clamp(0.0, 1.0);
            final opacity = (value < 0.5 ? value * 2 : (1 - value) * 2).clamp(
              0.3,
              1.0,
            );
            return Container(
              width: dotSize,
              height: dotSize,
              margin: EdgeInsets.symmetric(horizontal: dotSpacing),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withOpacity(opacity),
                shape: BoxShape.circle,
              ),
            );
          }),
        );
      },
    );
  }
}
