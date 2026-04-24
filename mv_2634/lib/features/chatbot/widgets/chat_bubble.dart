import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';
import '../../../core/constant/assets_path.dart';
import '../../../core/theme/theme.dart';
import '../models/chatMessage.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';

class ChatBubble extends StatelessWidget {
  final ChatMessage message;

  const ChatBubble({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    final isUser = message.isUser;
    final textFontSize = getValueForScreenType(
      context: context,
      mobile: 15.0,
      tablet: 22.0,
    );
    final maxBubbleWidth = getValueForScreenType(
      context: context,
      mobile: MediaQuery.of(context).size.width * 0.72,
      tablet: MediaQuery.of(context).size.width * 0.5,
    );
    const bubblePadding = 16.0;
    const bubbleVerticalPadding = 12.0;

    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isUser) BotAvatar(),
          Flexible(
            child: Container(
              constraints: BoxConstraints(maxWidth: maxBubbleWidth),
              margin: EdgeInsets.symmetric(
                vertical: getValueForScreenType(
                  context: context,
                  mobile: 4.0,
                  tablet: 6.0,
                ),
              ),
              padding: EdgeInsets.symmetric(
                horizontal: bubblePadding,
                vertical: bubbleVerticalPadding,
              ),
              decoration: BoxDecoration(
                color: isUser ? AppTheme.primaryColor : Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(18),
                  topRight: const Radius.circular(18),
                  bottomLeft: Radius.circular(isUser ? 18 : 4),
                  bottomRight: Radius.circular(isUser ? 4 : 18),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: isUser
                  ? Text(
                      message.text,
                      style: TextStyle(
                        fontSize: textFontSize,
                        height: 1.5,
                        color: Colors.white,
                      ),
                    )
                  : MarkdownBody(
                      data: message.text,
                      shrinkWrap: true,
                      styleSheet: MarkdownStyleSheet(
                        p: TextStyle(
                          fontSize: textFontSize,
                          height: 1.5,
                          color: AppTheme.textBlackColor,
                        ),
                        listBullet: TextStyle(
                          fontSize: textFontSize,
                          color: AppTheme.textBlackColor,
                        ),
                      ),
                    ),
            ),
          ),
          if (isUser) UserAvatar(),
        ],
      ),
    );
  }
}

class BotAvatar extends StatelessWidget {
  const BotAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    final avatarSize = getValueForScreenType(
      context: context,
      mobile: MediaQuery.of(context).size.width * 0.1,
      tablet: MediaQuery.of(context).size.width * 0.08,
    );
    final marginRight = getValueForScreenType(
      context: context,
      mobile: 8.0,
      tablet: 10.0,
    );

    return Container(
      width: avatarSize,
      height: avatarSize,
      margin: EdgeInsets.only(right: marginRight, bottom: 4),
      decoration: const BoxDecoration(shape: BoxShape.circle),
      child: Image.asset(AssetsPath.poster1),
    );
  }
}

class UserAvatar extends StatelessWidget {
  const UserAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    final avatarSize = getValueForScreenType(
      context: context,
      mobile: MediaQuery.of(context).size.width * 0.1,
      tablet: MediaQuery.of(context).size.width * 0.08,
    );
    final marginLeft = getValueForScreenType(
      context: context,
      mobile: 8.0,
      tablet: 10.0,
    );
    final iconSize = getValueForScreenType(
      context: context,
      mobile: 18.0,
      tablet: 24.0,
    );

    return Container(
      width: avatarSize,
      height: avatarSize,
      margin: EdgeInsets.only(left: marginLeft, bottom: 4),
      decoration: const BoxDecoration(
        color: AppTheme.backgroundButtonHoverColor,
        shape: BoxShape.circle,
      ),
      child: Icon(Icons.person_rounded, size: iconSize, color: Colors.white),
    );
  }
}
