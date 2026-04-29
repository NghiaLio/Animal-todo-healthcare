import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';
import '../../../core/constant/assets_path.dart';
import '../../../core/theme/theme.dart';

class ChatHeader extends StatelessWidget {
  const ChatHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final headerHeightFactor = 0.105;
    final headerHeight = height * headerHeightFactor;
    final topPaddingFactor = getValueForScreenType<double>(
      context: context,
      mobile: 0.05,
      tablet: 0.03,
    );
    final imageSizeFactor = getValueForScreenType(
      context: context,
      mobile: 0.08,
      tablet: 0.12,
    );

    return Container(
      height: headerHeight,
      width: width,
      padding: EdgeInsets.only(top: height * topPaddingFactor),
      decoration: const BoxDecoration(color: AppTheme.primaryColor),
      child: Center(
        child: Image.asset(
          AssetsPath.image1,
          height: height * imageSizeFactor,
          width: height * (imageSizeFactor * 1.2),
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
