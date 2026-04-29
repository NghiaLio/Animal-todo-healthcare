import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';
import '../../../../core/constant/add_new_pet_constants.dart';
import '../../../../core/theme/theme.dart';

import '../../../../core/utils/animal_type_utils.dart';

class GeneralInformationForm extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController breedController;
  final TextEditingController weightController;
  final TextEditingController dateOfBirthController;
  final String selectedSex;
  final String selectedAnimalType;
  final String selectedBreed;
  final ValueChanged<String?> onSexChanged;
  final ValueChanged<String?> onAnimalTypeChanged;
  final ValueChanged<String?> onBreedChanged;
  final VoidCallback onDateOfBirthTap;
  final double screenWidth;
  final double screenHeight;

  const GeneralInformationForm({
    super.key,
    required this.nameController,
    required this.breedController,
    required this.weightController,
    required this.dateOfBirthController,
    required this.selectedSex,
    required this.selectedAnimalType,
    required this.selectedBreed,
    required this.onSexChanged,
    required this.onAnimalTypeChanged,
    required this.onBreedChanged,
    required this.onDateOfBirthTap,
    required this.screenWidth,
    required this.screenHeight,
  });

  static const _kVerticalFieldSpacingFactor = 0.007;
  static const _kLabelSpacingFactor = 0.012;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        children: [
          _buildLabeledInput(
            context: context,
            label: "Pet's Name",
            child: TextFormField(
              controller: nameController,
              textCapitalization: TextCapitalization.words,
              textAlignVertical: TextAlignVertical.center,
              decoration: _inputDecoration(
                hintText: 'Enter pet name',
                context: context,
              ),
              style: _inputTextStyle(context),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Pet name is required';
                }
                return null;
              },
            ),
          ),
          SizedBox(height: screenHeight * _kVerticalFieldSpacingFactor),
          _buildLabeledInput(
            context: context,
            label: 'Sex',
            child: _buildDropdownField(
              context: context,
              value: selectedSex,
              items: sexOptions,
              onChanged: onSexChanged,
            ),
          ),
          SizedBox(height: screenHeight * _kVerticalFieldSpacingFactor),
          _buildLabeledInput(
            context: context,
            label: 'Animal Type',
            child: _buildDropdownField(
              context: context,
              value: selectedAnimalType,
              items: animalTypeLabels,
              onChanged: onAnimalTypeChanged,
            ),
          ),
          SizedBox(height: screenHeight * _kVerticalFieldSpacingFactor),
          _buildLabeledInput(
            context: context,
            label: 'Breed',
            child: _buildDropdownField(
              context: context,
              value: selectedBreed,
              items: breedOptions,
              onChanged: onBreedChanged,
            ),
          ),
          SizedBox(height: screenHeight * _kVerticalFieldSpacingFactor),
          _buildLabeledInput(
            context: context,
            label: 'Date of Birth',
            child: TextFormField(
              controller: dateOfBirthController,
              readOnly: true,
              onTap: onDateOfBirthTap,
              textAlignVertical: TextAlignVertical.center,
              style: _inputTextStyle(context),
              decoration: _inputDecoration(
                hintText: 'Select date of birth',
                suffixIcon: const Padding(
                  padding: EdgeInsets.only(right: 10),
                  child: Icon(Icons.calendar_today_rounded),
                ),
                context: context,
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Date of birth is required';
                }
                return null;
              },
            ),
          ),
          SizedBox(height: screenHeight * _kVerticalFieldSpacingFactor),
          _buildLabeledInput(
            context: context,
            label: 'Weight',
            child: TextFormField(
              style: _inputTextStyle(context),
              controller: weightController,
              textAlignVertical: TextAlignVertical.center,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
                // signed: true
              ),
              decoration: _inputDecoration(
                suffixText: 'Kg',
                hintText: 'Enter weight',
                context: context,
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Weight is required';
                }
                final normalizedWeight = _normalizeWeightInput(value);
                final weight = double.tryParse(normalizedWeight);
                if (weight == null || weight <= 0) {
                  return 'Enter a valid weight';
                }
                return null;
              },
            ),
          ),
        ],
      ),
    );
  }

  String _normalizeWeightInput(String value) {
    return value.replaceAll(',', '.').replaceAll(RegExp(r'[^0-9\.]'), '');
  }

  TextStyle? _inputTextStyle(BuildContext context) {
    return Theme.of(context).textTheme.bodySmall?.copyWith(
      fontWeight: FontWeight.w500,
      color: AppTheme.textBlackColor,
    );
  }

  Widget _buildLabeledInput({
    required BuildContext context,
    required String label,
    required Widget child,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label, style: _fieldLabelStyle(context)),
        SizedBox(height: screenWidth * _kLabelSpacingFactor),
        child,
      ],
    );
  }

  TextStyle? _fieldLabelStyle(BuildContext context) {
    return Theme.of(context).textTheme.bodySmall?.copyWith(
      fontSize: getValueForScreenType(context: context, mobile: 12, tablet: 18),
      color: AppTheme.textBlackColor.withOpacity(0.59),
      fontWeight: FontWeight.w400,
    );
  }

  Widget _buildDropdownField({
    required BuildContext context,
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return DropdownButtonFormField<String>(
      decoration: _inputDecoration(context: context),
      style: Theme.of(context).textTheme.bodySmall?.copyWith(
        fontWeight: FontWeight.w500,
        color: AppTheme.textBlackColor,
      ),
      value: items.contains(value) ? value : items.first,
      isExpanded: true,
      isDense: true,
      dropdownColor: AppTheme.backgroundColor,
      borderRadius: BorderRadius.circular(12),
      icon: Icon(Icons.keyboard_arrow_down_rounded, size: screenWidth * 0.045),
      items: items
          .map(
            (item) => DropdownMenuItem<String>(value: item, child: Text(item)),
          )
          .toList(),
      onChanged: onChanged,
    );
  }

  InputDecoration _inputDecoration({
    String? suffixText,
    Widget? suffixIcon,
    String? hintText,
    required BuildContext context,
  }) {
    final fieldMinHeight = getValueForScreenType<double>(
      context: context,
      mobile: 46,
      tablet: 56,
    );

    return InputDecoration(
      hintText: hintText,
      suffixText: suffixText,
      suffixIcon: suffixIcon,
      constraints: BoxConstraints(minHeight: fieldMinHeight),
      suffixIconConstraints: const BoxConstraints(minHeight: 20, minWidth: 20),
      filled: true,
      fillColor: AppTheme.backgroundColor,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: AppTheme.textBlackColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: AppTheme.textBlackColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: AppTheme.primaryColor, width: 1.2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.red, width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.red, width: 1.2),
      ),
      errorStyle: TextStyle(
        height: 0.8,
        fontSize: getValueForScreenType(
          context: context,
          mobile: 12,
          tablet: 18,
        ),
      ),
    );
  }
}
