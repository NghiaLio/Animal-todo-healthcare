// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/theme/theme.dart';
import '../../widgets/common/app_top_bar.dart';
import '../../widgets/common/custom_snackbar.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  Future<void> _launchPrivacyPolicy(BuildContext context) async {
    const url = 'https://www.google.com';
    try {
      final uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        CustomSnackbar.show(
          context: context,
          message: 'Could not launch privacy policy.',
          isSuccess: false,
        );
      }
    } catch (e) {
      CustomSnackbar.show(
        context: context,
        message: 'Error launching privacy policy.',
        isSuccess: false,
      );
    }
  }

  Future<void> _shareApp(BuildContext context) async {
    try {
      await Share.share(
        'Check out this amazing Pet Manager app! Download it now.',
        subject: 'Pet Manager App',
      );
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error sharing: $e')));
      }
    }
  }

  Future<void> _rateApp(BuildContext context) async {
    try {
      final InAppReview inAppReview = InAppReview.instance;
      if (await inAppReview.isAvailable()) {
        inAppReview.requestReview();
      } else {
        CustomSnackbar.show(
          context: context,
          message: 'Could not launch rate app.',
          isSuccess: false,
        );
      }
    } catch (e) {
      CustomSnackbar.show(
        context: context,
        message: 'Error rating app.',
        isSuccess: false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: Column(
        children: [
          AppTopBar(
            title: 'Settings',
            backgroundColor: AppTheme.primaryColor,
            titleColor: AppTheme.textWhiteColor,
            leadingSlotFactor: getValueForScreenType(
              context: context,
              mobile: 0.09,
              tablet: 0.07,
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _SettingItem(
                    icon: Icons.share_rounded,
                    title: 'Share App',
                    subtitle: 'Share this app with your friends',
                    onTap: () => _shareApp(context),
                  ),
                  const SizedBox(height: 12),
                  _SettingItem(
                    icon: Icons.star_rounded,
                    title: 'Rate App',
                    subtitle: 'Rate us on the app store',
                    onTap: () => _rateApp(context),
                  ),
                  const SizedBox(height: 12),
                  _SettingItem(
                    icon: Icons.policy_rounded,
                    title: 'Privacy Policy',
                    subtitle: 'Read our privacy policy',
                    onTap: () => _launchPrivacyPolicy(context),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SettingItem extends StatefulWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _SettingItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  State<_SettingItem> createState() => _SettingItemState();
}

class _SettingItemState extends State<_SettingItem> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final double controlSize = getValueForScreenType(
      context: context,
      mobile: MediaQuery.of(context).size.width * 0.1,
      tablet: MediaQuery.of(context).size.width * 0.08,
    );
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: widget.onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        decoration: BoxDecoration(
          color: _isPressed
              ? AppTheme.backgroundButtonHoverColor
              : AppTheme.backgroundButtonColor,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: AppTheme.boxshadowColor.withOpacity(0.15),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
          child: Row(
            children: [
              // Icon
              Container(
                width: controlSize,
                height: controlSize,
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  widget.icon,
                  color: AppTheme.primaryColor,
                  size: getValueForScreenType(
                    context: context,
                    mobile: 24,
                    tablet: 34,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              // Title & Subtitle
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.title,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppTheme.textWhiteColor,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.subtitle,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppTheme.textWhiteColor.withOpacity(0.7),
                        fontSize: getValueForScreenType(
                          context: context,
                          mobile: 12,
                          tablet: 18,
                        ),
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              // Arrow Icon
              Icon(
                Icons.arrow_forward_ios_rounded,
                color: AppTheme.textWhiteColor.withOpacity(0.6),
                size: getValueForScreenType(
                  context: context,
                  mobile: 18,
                  tablet: 24,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
