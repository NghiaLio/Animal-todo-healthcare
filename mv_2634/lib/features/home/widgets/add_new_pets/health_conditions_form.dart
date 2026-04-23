import 'package:flutter/material.dart';
import '../../../../core/theme/theme.dart';

class HealthConditionsForm extends StatelessWidget {
  final TextEditingController allergyController;
  final double screenWidth;
  final double screenHeight;

  const HealthConditionsForm({
    super.key,
    required this.allergyController,
    required this.screenWidth,
    required this.screenHeight,
  });

  static const _kLabelSpacingFactor = 0.012;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Allergies', style: _fieldLabelStyle(context)),
          SizedBox(height: screenWidth * _kLabelSpacingFactor),
          TextFormField(
            controller: allergyController,
            decoration: _inputDecoration(hintText: 'Enter allergies'),
            style: _inputTextStyle(context),
            validator: (value) {
              if (value != null && value.length > 200) {
                return 'Allergies info is too long';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }

  TextStyle? _fieldLabelStyle(BuildContext context) {
    return Theme.of(context).textTheme.bodySmall?.copyWith(
      fontSize: 12,
      color: AppTheme.textBlackColor.withOpacity(0.59),
      fontWeight: FontWeight.w400,
    );
  }

  TextStyle? _inputTextStyle(BuildContext context) {
    return Theme.of(context).textTheme.bodySmall?.copyWith(
      fontWeight: FontWeight.w500,
      color: AppTheme.textBlackColor,
    );
  }

  InputDecoration _inputDecoration({String? hintText}) {
    return InputDecoration(
      hintText: hintText,
      filled: true,
      fillColor: AppTheme.backgroundColor,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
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
      errorStyle: const TextStyle(height: 0.8, fontSize: 11),
    );
  }
}
