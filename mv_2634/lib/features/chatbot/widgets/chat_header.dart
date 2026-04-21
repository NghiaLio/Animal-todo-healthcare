import 'package:flutter/material.dart';
import '../../../core/constant/assets_path.dart';
import '../../../core/theme/theme.dart';

class ChatHeader extends StatelessWidget {
  const ChatHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;

    return Container(
      height: height * 0.12 - 3,
      width: width,
      padding: EdgeInsets.only(top: height * 0.04),
      decoration: const BoxDecoration(color: AppTheme.primaryColor),
      child: Center(
        child: Image.asset(
          AssetsPath.image1,
          height: height * 0.1,
          width: height * 0.12,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
