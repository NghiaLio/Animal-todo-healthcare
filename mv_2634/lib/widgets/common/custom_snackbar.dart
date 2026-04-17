import 'package:flutter/material.dart';

import '../../core/theme/theme.dart';

class CustomSnackbar {
  static void show({
    required BuildContext context,
    required String message,
    bool isSuccess = true,
    Duration duration = const Duration(seconds: 3),
  }) {
    final snackBar = SnackBar(
      content: Text(
        message,
        style: TextStyle(
          color: isSuccess ? AppTheme.textWhiteColor : Colors.red,
          fontWeight: FontWeight.w500,
        ),
      ),
      backgroundColor: isSuccess ? AppTheme.primaryColor : Colors.red.shade700,
      duration: duration,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      margin: const EdgeInsets.all(16),
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
}
