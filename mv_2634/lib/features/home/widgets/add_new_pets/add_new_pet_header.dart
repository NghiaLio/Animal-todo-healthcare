import 'dart:io';
import 'package:flutter/material.dart';
import '../../../../core/constant/assets_path.dart';
import '../../../../core/theme/theme.dart';

class AddNewPetHeader extends StatelessWidget {
  const AddNewPetHeader({
    super.key,
    required this.imagePath,
    required this.onCameraTap,
  });

  final String? imagePath;
  final Future<void> Function() onCameraTap;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Stack(
      alignment: Alignment.topCenter,
      children: [
        Container(
          height: screenHeight * 0.08,
          decoration: BoxDecoration(
            color: AppTheme.backgroundButtonColor,
            borderRadius: const BorderRadius.all(Radius.circular(26)),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(AssetsPath.whiskers1, width: screenWidth * 0.18),
            Stack(
              children: [
                Container(
                  width: screenWidth * 0.26,
                  height: screenWidth * 0.26,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      image: imagePath != null && File(imagePath!).existsSync()
                          ? FileImage(File(imagePath!))
                          : const AssetImage(AssetsPath.poster1)
                                as ImageProvider,
                      fit: BoxFit.cover,
                    ),
                    border: Border.all(color: Colors.white, width: 6),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.boxshadowColor,
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: GestureDetector(
                    onTap: onCameraTap,
                    child: Container(
                      width: screenWidth * 0.08,
                      height: screenWidth * 0.08,
                      decoration: BoxDecoration(
                        color: AppTheme.backgroundButtonColor,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 3),
                      ),
                      child: const Icon(
                        Icons.camera_alt_rounded,
                        color: AppTheme.textWhiteColor,
                        size: 18,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Image.asset(AssetsPath.whiskers2, width: screenWidth * 0.18),
          ],
        ),
      ],
    );
  }
}
