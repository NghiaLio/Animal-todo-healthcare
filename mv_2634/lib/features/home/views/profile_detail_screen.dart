import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';
import '../../../core/theme/theme.dart';
import '../models/animalsModels.dart';
import '../../../widgets/common/app_top_bar.dart';
import '../../../widgets/common/app_action_button.dart';
import 'add_new_pet_screen.dart';
import '../widgets/info_card.dart';

class ProfileDetailScreen extends StatelessWidget {
  const ProfileDetailScreen({
    super.key,
    required this.selectedPet,
    required this.formatAnimalType,
    required this.formatDobAndAge,
  });

  final Animal selectedPet;
  final String Function(AnimalType type) formatAnimalType;
  final String Function(DateTime dob) formatDobAndAge;

  void _navigateToEditScreen(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => AddNewPetScreen(
          initialPet: selectedPet,
          selectedDay: selectedPet.createdAt,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final horizontalPadding = getValueForScreenType<double>(
      context: context,
      mobile: screenWidth * 0.04,
      tablet: screenWidth * 0.1,
    );

    final titleFontSize = getValueForScreenType<double>(
      context: context,
      mobile: screenWidth * 0.085,
      tablet: screenWidth * 0.06,
    );

    return Scaffold(
      backgroundColor: AppTheme.secondBackgroundColor,
      body: Column(
        children: [
          AppTopBar(
            title: "${selectedPet.name}'s Profile",
            action: null,
            onBackPressed: () => Navigator.of(context).pop(),
            leadingSlotFactor: getValueForScreenType(
              context: context,
              mobile: 0.09,
              tablet: 0.07,
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  horizontalPadding,
                  screenHeight * 0.02,
                  horizontalPadding,
                  screenHeight * 0.03,
                ),
                child: Column(
                  children: [
                    Text(
                      'Pet Information',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontSize: titleFontSize,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.textBlackColor,
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.03),
                    ProfileInfoRow(
                      label: 'Name',
                      value: selectedPet.name,
                      icon: Icons.person_outline,
                      screenWidth: screenWidth,
                      screenHeight: screenHeight,
                      rowHeightFactor: 0.075,
                      labelWidthFactor: 0.38,
                      fontSizeFactor: 0.04,
                      iconSizeFactor: 0.07,
                      shadowOffset: const Offset(5, 5),
                      horizontalPaddingFactor: 0.035,
                      spacingAfterDividerFactor: 0.02,
                      spacingAfterIconFactor: 0.024,
                    ),
                    SizedBox(height: screenHeight * 0.014),
                    ProfileInfoRow(
                      label: 'Sex',
                      value: selectedPet.sex,
                      icon: selectedPet.sex.toLowerCase() == 'female'
                          ? Icons.female
                          : Icons.male,
                      screenWidth: screenWidth,
                      screenHeight: screenHeight,
                      rowHeightFactor: 0.075,
                      labelWidthFactor: 0.38,
                      fontSizeFactor: 0.04,
                      iconSizeFactor: 0.07,
                      shadowOffset: const Offset(5, 5),
                      horizontalPaddingFactor: 0.035,
                      spacingAfterDividerFactor: 0.02,
                      spacingAfterIconFactor: 0.024,
                    ),
                    SizedBox(height: screenHeight * 0.014),
                    ProfileInfoRow(
                      label: 'Type',
                      value: formatAnimalType(selectedPet.type),
                      icon: Icons.pets,
                      screenWidth: screenWidth,
                      screenHeight: screenHeight,
                      rowHeightFactor: 0.075,
                      labelWidthFactor: 0.38,
                      fontSizeFactor: 0.04,
                      iconSizeFactor: 0.07,
                      shadowOffset: const Offset(5, 5),
                      horizontalPaddingFactor: 0.035,
                      spacingAfterDividerFactor: 0.02,
                      spacingAfterIconFactor: 0.024,
                    ),
                    SizedBox(height: screenHeight * 0.014),
                    ProfileInfoRow(
                      label: 'Breed',
                      value: selectedPet.breed,
                      icon: Icons.flag_outlined,
                      screenWidth: screenWidth,
                      screenHeight: screenHeight,
                      rowHeightFactor: 0.075,
                      labelWidthFactor: 0.38,
                      fontSizeFactor: 0.04,
                      iconSizeFactor: 0.07,
                      shadowOffset: const Offset(5, 5),
                      horizontalPaddingFactor: 0.035,
                      spacingAfterDividerFactor: 0.02,
                      spacingAfterIconFactor: 0.024,
                    ),
                    SizedBox(height: screenHeight * 0.014),
                    ProfileInfoRow(
                      label: 'DoB',
                      value: formatDobAndAge(selectedPet.dateOfBirth),
                      icon: Icons.calendar_month_outlined,
                      screenWidth: screenWidth,
                      screenHeight: screenHeight,
                      rowHeightFactor: 0.075,
                      labelWidthFactor: 0.38,
                      fontSizeFactor: 0.04,
                      iconSizeFactor: 0.07,
                      shadowOffset: const Offset(5, 5),
                      horizontalPaddingFactor: 0.035,
                      spacingAfterDividerFactor: 0.02,
                      spacingAfterIconFactor: 0.024,
                    ),
                    SizedBox(height: screenHeight * 0.014),
                    ProfileInfoRow(
                      label: 'Weight',
                      value: '${_formatWeight(selectedPet.weight)} Kg',
                      icon: Icons.shopping_bag_outlined,
                      screenWidth: screenWidth,
                      screenHeight: screenHeight,
                      rowHeightFactor: 0.075,
                      labelWidthFactor: 0.38,
                      fontSizeFactor: 0.04,
                      iconSizeFactor: 0.07,
                      shadowOffset: const Offset(5, 5),
                      horizontalPaddingFactor: 0.035,
                      spacingAfterDividerFactor: 0.02,
                      spacingAfterIconFactor: 0.024,
                    ),
                    SizedBox(height: screenHeight * 0.014),
                    ProfileInfoRow(
                      label: 'Conditions',
                      value: _formatCondition(selectedPet.allergies),
                      icon: Icons.medical_services_outlined,
                      screenWidth: screenWidth,
                      screenHeight: screenHeight,
                      rowHeightFactor: 0.075,
                      labelWidthFactor: 0.38,
                      fontSizeFactor: 0.04,
                      iconSizeFactor: 0.07,
                      shadowOffset: const Offset(5, 5),
                      horizontalPaddingFactor: 0.035,
                      spacingAfterDividerFactor: 0.02,
                      spacingAfterIconFactor: 0.024,
                    ),
                    SizedBox(height: screenHeight * 0.04),
                    AppActionButton(
                      label: 'Edit',
                      textSize: getValueForScreenType(
                        context: context,
                        mobile: 24,
                        tablet: 36,
                      ),
                      iconSize: getValueForScreenType(
                        context: context,
                        mobile: 24,
                        tablet: 36,
                      ),
                      labelSpacing: 10,
                      icon: Icons.handyman_outlined,
                      pinIconToEdge: false,
                      width: screenWidth * 0.4,
                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.04,
                        vertical: screenHeight * 0.012,
                      ),
                      borderRadius: 50,
                      onTap: () {
                        _navigateToEditScreen(context);
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatWeight(double weight) {
    if (weight == weight.roundToDouble()) {
      return weight.toStringAsFixed(0);
    }
    return weight.toStringAsFixed(1);
  }

  String _formatCondition(String value) {
    if (value.trim().isEmpty) {
      return 'None';
    }

    if (value.toLowerCase() == 'none' ||
        value.toLowerCase().contains('allergy')) {
      return value;
    }

    return '$value allergy';
  }
}
