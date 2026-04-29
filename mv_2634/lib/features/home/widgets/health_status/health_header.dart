import 'package:flutter/material.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/constant/assets_path.dart';

class HealthHeader extends StatelessWidget {
  final VoidCallback onAddPetPressed;
  final double screenWidth;

  const HealthHeader({
    super.key,
    required this.screenWidth,
    required this.onAddPetPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 10),
      child: Container(
        width: double.infinity,
        height: MediaQuery.of(context).size.height * 0.06,
        decoration: BoxDecoration(
          color: AppTheme.backgroundColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppTheme.primaryColor, width: 6),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
        child: Row(
          children: [
            Image.asset(AssetsPath.image27, fit: BoxFit.cover),
            const SizedBox(width: 10),
            Text(
              'Nutrition / Diet',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppTheme.textBlackColor,
              ),
            ),
            
          ],
        ),
      ),
    );
  }
}
