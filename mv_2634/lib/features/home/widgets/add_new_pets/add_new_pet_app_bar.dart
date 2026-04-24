import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';
import '../../../../core/constant/assets_path.dart';
import '../../../../core/theme/theme.dart';
import '../../../../widgets/common/custom_back_button.dart';

class AddNewPetAppBar extends StatelessWidget {
  final bool isEdit;
  const AddNewPetAppBar({super.key, this.isEdit = false});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        screenWidth * 0.04,
        screenHeight * 0.01,
        screenWidth * 0.04,
        screenHeight * 0.01,
      ),
      child: Container(
        height: screenHeight * 0.07 - 5,
        decoration: BoxDecoration(
          color: AppTheme.primaryColor,
          borderRadius: BorderRadius.circular(50),
        ),
        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.035),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomBackButton(
              onPressed: () {
                FocusManager.instance.primaryFocus?.unfocus();
                Navigator.of(context).pop();
              },
              size: getValueForScreenType(
                context: context,
                mobile: screenWidth * 0.085,
                tablet: screenWidth * 0.07,
              ),
            ),
            Text(
              isEdit ? 'Edit Pet' : 'Add New Pet',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: AppTheme.textWhiteColor,
                fontWeight: FontWeight.w800,
              ),
            ),
            Image.asset(
              AssetsPath.image47,
              width: getValueForScreenType(
                context: context,
                mobile: screenWidth * 0.085,
                tablet: screenWidth * 0.07,
              ),
              fit: BoxFit.contain,
            ),
          ],
        ),
      ),
    );
  }
}
