// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:responsive_builder/responsive_builder.dart';
import '../core/constant/assets_path.dart';
import '../core/theme/theme.dart';
import 'mainApp.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool _isLoading = false;

  void _navigateToMainApp() {
    setState(() => _isLoading = true);
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MainApp()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SafeArea(
        child: SizedBox(
          width: screenWidth,
          height: screenHeight,
          child: Column(
            children: [
              const SizedBox(height: 30),
              _buildHeader(screenWidth, screenHeight),
              _buildBodyBanner(screenWidth, screenHeight),
              const SizedBox(height: 30),
              _isLoading
                  ? _buildLoadingIndicator()
                  : _buildButton(context, screenWidth, _navigateToMainApp),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(double screenWidth, double screenHeight) {
    return Column(
      children: [
        Stack(
          children: [
            Container(
              height: screenHeight * 0.05,
              width: screenWidth,
              color: AppTheme.primaryColor,
            ),
            Padding(
              padding: EdgeInsets.only(left: screenWidth * 0.15 + 10),
              child: Container(
                color: AppTheme.backgroundColor,
                padding: EdgeInsets.all(4.0),
                child: Image.asset(
                  AssetsPath.textImage1,
                  width: screenWidth * 0.3,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Image.asset(AssetsPath.textImage2, width: screenWidth * 0.9 - 10),
      ],
    );
  }

  Widget _buildBodyBanner(double screenWidth, double screenHeight) {
    double size = getValueForScreenType(
      context: context,
      mobile: screenHeight * 0.4,
      tablet: screenHeight * 0.45,
    );
    return SizedBox(
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 50.0),
            child: Center(
              child: Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
          Center(
            child: Image.asset(
              AssetsPath.homeBanner,
              width: screenWidth * 0.85 + 15,
              height: screenHeight * 0.6,
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildButton(
    BuildContext context,
    double screenWidth,
    Function()? onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        width: screenWidth * 0.8,
        decoration: BoxDecoration(
          border: Border.all(color: AppTheme.primaryColor, width: 6.0),
          borderRadius: BorderRadius.circular(50),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Center(
              child: Text(
                'Let\'s Start!',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: getValueForScreenType(
                    context: context,
                    mobile: 22,
                    tablet: 26,
                  ),
                ),
              ),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: Image.asset(
                AssetsPath.forwardRight,
                width: screenWidth * 0.06,
                height: screenWidth * 0.06,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingIndicator() {
    return LoadingAnimationWidget.progressiveDots(
      color: AppTheme.primaryColor,
      size: getValueForScreenType(context: context, mobile: 50, tablet: 70),
    );
  }
}
