import 'package:flutter/material.dart';
import '../../../../core/theme/theme.dart';
import '../../../../widgets/common/app_action_button.dart';

class PetHeader extends StatelessWidget {
  const PetHeader({
    super.key,
    required this.screenWidth,
    required this.screenHeight,
    required this.name,
    required this.onAddPetPressed,
  });

  final double screenWidth;
  final double screenHeight;
  final String name;
  final VoidCallback onAddPetPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 6.0),
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.primaryColor,
          borderRadius: BorderRadius.circular(20),
        ),
        height: screenHeight * 0.07 - 5,
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
        child: Container(
          decoration: BoxDecoration(
            color: AppTheme.backgroundColor,
            borderRadius: BorderRadius.circular(50),
          ),
          padding: const EdgeInsets.all(4.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 8.0),
                child: Text(
                  name,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
              AppActionButton(
                label: 'Add new Pet',
                icon: Icons.add_circle_outline_rounded,
                // iconPosition: AppActionButtonIconPosition.,
                pinIconToEdge: false,
                width: screenWidth * 0.35,
                padding: const EdgeInsets.symmetric(
                  horizontal: 6.0,
                  vertical: 6.0,
                ),
                borderRadius: 50,
                onTap: onAddPetPressed,
                textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppTheme.textWhiteColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
