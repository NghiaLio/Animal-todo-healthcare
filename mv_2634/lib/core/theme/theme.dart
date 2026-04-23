import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AppTheme {
  static const primaryColor = Color(0xFF6DAB23);
  static const backgroundButtonColor = Color(0xFF63503E);
  static const backgroundButtonHoverColor = Color(0xFF9D8B79);
  static const backgroundColor = Colors.white;
  static const secondBackgroundColor = Color(0xFFDEC7AD);
  static const boxshadowColor = Color(0x757575B0);
  static const textBlackColor = Color(0xFF0E0E0E);
  static const textWhiteColor = Colors.white;

  static ThemeData getTheme(bool isTablet) {
    final scale = isTablet ? 1.5 : 1.0;
    final textTheme = TextTheme(
      bodyMedium: TextStyle(
        color: textBlackColor,
        fontSize: 16 * scale,
        fontWeight: FontWeight.w400,
      ),
      bodyLarge: TextStyle(
        color: textBlackColor,
        fontSize: 20 * scale,
        fontWeight: FontWeight.w600,
      ),
      bodySmall: TextStyle(
        color: textBlackColor,
        fontSize: 14 * scale,
        fontWeight: FontWeight.w400,
      ),
      titleMedium: TextStyle(
        color: textBlackColor,
        fontSize: 24 * scale,
        fontWeight: FontWeight.w700,
      ),
      titleLarge: TextStyle(
        color: textBlackColor,
        fontSize: 30 * scale,
        fontWeight: FontWeight.w700,
      ),
      titleSmall: TextStyle(
        color: textBlackColor,
        fontSize: 16 * scale,
        fontWeight: FontWeight.w600,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      platform: TargetPlatform.iOS,
      fontFamily: 'Urbanist',
      primaryColor: primaryColor,
      scaffoldBackgroundColor: backgroundColor,
      textTheme: textTheme,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        brightness: Brightness.light,
      ).copyWith(surface: backgroundColor),
      cupertinoOverrideTheme: const CupertinoThemeData(
        primaryColor: primaryColor,
        scaffoldBackgroundColor: backgroundColor,
        barBackgroundColor: backgroundColor,
        textTheme: CupertinoTextThemeData(primaryColor: textBlackColor),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: backgroundColor,
        foregroundColor: textBlackColor,
        centerTitle: true,
        elevation: 0,
        titleTextStyle: TextStyle(
          fontFamily: 'Urbanist',
          fontSize: 20 * scale,
          fontWeight: FontWeight.w700,
          color: textBlackColor,
        ),
      ),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: <TargetPlatform, PageTransitionsBuilder>{
          TargetPlatform.android: CupertinoPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
        },
      ),
    );
  }
}
