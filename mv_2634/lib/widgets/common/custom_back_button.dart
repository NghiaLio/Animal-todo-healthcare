// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

import '../../core/constant/assets_path.dart';


class CustomBackButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String iconAsset;
  final double size;
  const CustomBackButton({
    super.key,
    this.onPressed,
    this.iconAsset = AssetsPath.frame18383,
    this.size = 80,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed ?? () => Navigator.of(context).pop(),
      child: SizedBox(
        width: size,
        height: size,
        child: Image.asset(iconAsset, fit: BoxFit.contain),
      ),
    );
  }
}
