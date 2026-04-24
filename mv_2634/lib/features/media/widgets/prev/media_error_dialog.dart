import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';
import '../../../../core/theme/theme.dart';

class MediaErrorDialog extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const MediaErrorDialog({
    super.key,
    required this.message,
    required this.onRetry,
  });

  static Future<void> show(
    BuildContext context, {
    required String message,
    required VoidCallback onRetry,
  }) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => MediaErrorDialog(message: message, onRetry: onRetry),
    );
  }

  @override
  Widget build(BuildContext context) {
    final containerSize = getValueForScreenType(
      context: context,
      mobile: 64.0,
      tablet: 80.0,
    );
    final iconSize = getValueForScreenType(
      context: context,
      mobile: 32.0,
      tablet: 40.0,
    );
    final spacing1 = getValueForScreenType(
      context: context,
      mobile: 16.0,
      tablet: 20.0,
    );
    final spacing2 = getValueForScreenType(
      context: context,
      mobile: 10.0,
      tablet: 12.0,
    );
    final spacing3 = getValueForScreenType(
      context: context,
      mobile: 24.0,
      tablet: 32.0,
    );
    final buttonSpacing = getValueForScreenType(
      context: context,
      mobile: 12.0,
      tablet: 16.0,
    );
    final titleFontSize = getValueForScreenType(
      context: context,
      mobile: 16.0,
      tablet: 24.0,
    );
    final messageFontSize = getValueForScreenType(
      context: context,
      mobile: 13.0,
      tablet: 18.0,
    );
    final buttonPadding = getValueForScreenType(
      context: context,
      mobile: 12.0,
      tablet: 14.0,
    );
    final buttonIconSize = getValueForScreenType(
      context: context,
      mobile: 18.0,
      tablet: 28.0,
    );
    final dialogPaddingHorizontal = getValueForScreenType(
      context: context,
      mobile: 24.0,
      tablet: 32.0,
    );
    final dialogPaddingVertical = getValueForScreenType(
      context: context,
      mobile: 28.0,
      tablet: 36.0,
    );

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: dialogPaddingHorizontal,
          vertical: dialogPaddingVertical,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: containerSize,
              height: containerSize,
              decoration: BoxDecoration(
                color: const Color(0xFFFFEEEE),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.wifi_off_rounded,
                color: const Color(0xFFE53935),
                size: iconSize,
              ),
            ),
            SizedBox(height: spacing1),
            Text(
              'Oops! Something went wrong',
              textAlign: TextAlign.center,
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
              message,
              textAlign: TextAlign.center,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style:
                  Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: messageFontSize,
                    color: const Color(0xFF888888),
                    height: 1.5,
                  ) ??
                  TextStyle(
                    fontSize: messageFontSize,
                    color: const Color(0xFF888888),
                    height: 1.5,
                  ),
            ),
            SizedBox(height: spacing3),
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: buttonPadding),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: const BorderSide(color: Color(0xFFDDDDDD)),
                      ),
                    ),
                    child: Text(
                      'Dismiss',
                      style:
                          Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: const Color(0xFF888888),
                            fontWeight: FontWeight.w600,
                          ) ??
                          TextStyle(
                            color: const Color(0xFF888888),
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ),
                ),
                SizedBox(width: buttonSpacing),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.of(context).pop();
                      onRetry();
                    },
                    icon: Icon(Icons.refresh_rounded, size: buttonIconSize),
                    label: Text(
                      'Retry',
                      style:
                          Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ) ??
                          TextStyle(
                            fontSize: messageFontSize,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryColor,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: buttonPadding),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
