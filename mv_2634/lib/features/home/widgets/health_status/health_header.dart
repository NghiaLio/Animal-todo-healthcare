import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/constant/assets_path.dart';
import '../../../../widgets/common/app_action_button.dart';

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
            const Spacer(),
            AppActionButton(
              label: 'Add Entry',
              icon: Icons.add_circle_outline_rounded,
              labelSpacing: screenWidth * 0.02,
              // iconPosition: AppActionButtonIconPosition.trailing,
              width: getValueForScreenType(
                context: context,
                mobile: screenWidth * 0.3 - 5,
                tablet: screenWidth * 0.25 - 5,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: 4.0,
                vertical: 4.0,
              ),
              borderRadius: 50,
              pinIconToEdge: false,
              onTap: onAddPetPressed,
              textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppTheme.textWhiteColor,
                fontWeight: FontWeight.w600,
              ),
              iconSize: getValueForScreenType(
                context: context,
                mobile: 18,
                tablet: 27,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
