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
          fontWeight: FontWeight.w600,
        ),
      ),
      backgroundColor: isSuccess
          ? AppTheme.primaryColor
          : const Color.fromARGB(255, 232, 155, 150),
      duration: duration,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      margin: const EdgeInsets.all(16),
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
}
