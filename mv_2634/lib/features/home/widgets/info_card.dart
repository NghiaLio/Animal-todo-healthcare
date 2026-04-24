import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';
import '../../../core/theme/theme.dart';
import '../../../core/constant/assets_path.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/animalsModels.dart';
import '../../../widgets/common/app_action_button.dart';
import '../../../widgets/common/custom_snackbar.dart';
import '../views/profile_detail_screen.dart';
import '../views/health_status_detail_screen.dart';
import '../bloc/homeEvent.dart';
import '../bloc/homeBloc.dart';
import '../../todo/models/animalsTodoTask.dart';
// ignore_for_file: deprecated_member_use

enum InfoCardType { profile, healthStatus }

class InfoCard extends StatelessWidget {
  const InfoCard({
    super.key,
    required this.screenWidth,
    required this.screenHeight,
    required this.type,
    required this.selectedPet,
    required this.formatAnimalType,
    required this.formatDobAndAge,
    required this.selectedDay,
  });

  final double screenWidth;
  final double screenHeight;
  final InfoCardType type;
  final Animal? selectedPet;
  final String Function(AnimalType type) formatAnimalType;
  final String Function(DateTime dob) formatDobAndAge;
  final DateTime selectedDay;

  bool get isProfile => type == InfoCardType.profile;

  Future<void> _navigateToDetailScreen(BuildContext context) async {
    final pet = selectedPet;
    if (pet == null) {
      CustomSnackbar.show(
        context: context,
        message: 'No pet selected',
        isSuccess: false,
      );
      return;
    }

    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => isProfile
            ? ProfileDetailScreen(
                selectedPet: pet,
                formatAnimalType: formatAnimalType,
                formatDobAndAge: formatDobAndAge,
              )
            : HealthStatusDetailScreen(
                selectedPet: pet,
                selectedDay: selectedDay,
              ),
      ),
    );

    if (context.mounted) {
      context.read<HomeBloc>().add(LoadAnimalsEvent(selectedDay: selectedDay));
    }
  }

  Widget _buildTitle(BuildContext context) {
    return Container(
      height: screenHeight * 0.045,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppTheme.primaryColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(
        child: Text(
          isProfile ? 'Profile' : 'Health Status',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w800,
            color: AppTheme.textWhiteColor,
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyPetState() {
    return const Center(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 20.0),
        child: Text('No pet selected'),
      ),
    );
  }

  Widget _buildCardContent() {
    final pet = selectedPet;
    if (pet == null) {
      return _buildEmptyPetState();
    }

    if (isProfile) {
      return _ProfileInfoList(
        screenWidth: screenWidth,
        screenHeight: screenHeight,
        selectedPet: pet,
        formatAnimalType: formatAnimalType,
        formatDobAndAge: formatDobAndAge,
      );
    }

    return _HealthStatusList(
      screenWidth: screenWidth,
      screenHeight: screenHeight,
      animalsTodoTask: pet.todoTasks,
    );
  }

  Widget _buildDetailsButton(BuildContext context) {
    return Center(
      child: AppActionButton(
        label: 'Details',
        iconAsset: AssetsPath.rightArrow,
        // iconPosition: AppActionButtonIconPosition.trailing,
        pinIconToEdge: false,
        width: screenWidth * 0.3 - 10,
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
        borderRadius: 24,
        onTap: () => _navigateToDetailScreen(context),
        textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
          fontSize: getValueForScreenType(
            context: context,
            mobile: 13,
            tablet: 18,
          ),
          fontWeight: FontWeight.w800,
          color: AppTheme.textWhiteColor,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            margin: const EdgeInsets.only(right: 4),
            padding: const EdgeInsets.only(bottom: 6.0),
            decoration: BoxDecoration(
              color: AppTheme.backgroundColor,
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [
                BoxShadow(
                  color: Color.fromRGBO(117, 117, 117, 0.69),
                  offset: Offset(4, 4),
                  blurRadius: 0,
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildTitle(context),
                _buildCardContent(),
                const SizedBox(height: 12),
                _buildDetailsButton(context),
              ],
            ),
          ),
          Positioned(
            top: -10,
            right: -8,
            child: Image.asset(
              AssetsPath.pinStreamline,
              height: screenHeight * 0.05,
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileInfoList extends StatelessWidget {
  const _ProfileInfoList({
    required this.screenWidth,
    required this.screenHeight,
    required this.selectedPet,
    required this.formatAnimalType,
    required this.formatDobAndAge,
  });

  final double screenWidth;
  final double screenHeight;
  final Animal selectedPet;
  final String Function(AnimalType type) formatAnimalType;
  final String Function(DateTime dob) formatDobAndAge;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        children: [
          ProfileInfoRow(
            label: 'Name',
            value: selectedPet.name,
            icon: Icons.person,
            screenWidth: screenWidth,
            screenHeight: screenHeight,
          ),
          SizedBox(height: screenHeight * 0.006),
          ProfileInfoRow(
            label: 'Type',
            value: formatAnimalType(selectedPet.type),
            icon: Icons.pets,
            screenWidth: screenWidth,
            screenHeight: screenHeight,
          ),
          SizedBox(height: screenHeight * 0.006),
          ProfileInfoRow(
            label: 'Breed',
            value: selectedPet.breed,
            icon: Icons.info_outline,
            screenWidth: screenWidth,
            screenHeight: screenHeight,
          ),
          SizedBox(height: screenHeight * 0.006),
          ProfileInfoRow(
            label: 'DOB',
            value: formatDobAndAge(selectedPet.dateOfBirth),
            icon: null,
            screenWidth: screenWidth,
            screenHeight: screenHeight,
          ),
        ],
      ),
    );
  }
}

class ProfileInfoRow extends StatelessWidget {
  const ProfileInfoRow({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    required this.screenWidth,
    required this.screenHeight,
    this.rowHeightFactor = 0.04,
    this.labelWidthFactor = 0.12,
    this.fontSizeFactor = 0.02,
    this.iconSizeFactor = 0.03,
    this.shadowOffset = const Offset(3, 3),
    this.horizontalPaddingFactor = 0.02,
    this.spacingAfterDividerFactor = 0.015,
    this.spacingAfterIconFactor = 0.02,
  });

  final String label;
  final String value;
  final IconData? icon;
  final double screenWidth;
  final double screenHeight;
  final double rowHeightFactor;
  final double labelWidthFactor;
  final double fontSizeFactor;
  final double iconSizeFactor;
  final Offset shadowOffset;
  final double horizontalPaddingFactor;
  final double spacingAfterDividerFactor;
  final double spacingAfterIconFactor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: screenHeight * rowHeightFactor,
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth * horizontalPaddingFactor,
      ),
      decoration:
          BoxDecoration(
            color: AppTheme.backgroundColor,
            borderRadius: BorderRadius.circular(50),
            boxShadow: const [
              BoxShadow(
                color: Color.fromRGBO(117, 117, 117, 0.69),
                blurRadius: 0,
              ),
            ],
          ).copyWith(
            boxShadow: [
              BoxShadow(
                color: const Color.fromRGBO(117, 117, 117, 0.69),
                offset: shadowOffset,
                blurRadius: 0,
              ),
            ],
          ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: screenWidth * labelWidthFactor,
            child: Text(
              '$label:',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w400,
                fontSize: screenWidth * fontSizeFactor,
              ),
            ),
          ),
          Container(
            width: screenWidth * 0.002,
            height: double.infinity,
            color: AppTheme.textBlackColor,
          ),
          SizedBox(width: screenWidth * spacingAfterDividerFactor),
          if (icon != null) ...[
            Icon(
              icon,
              size: screenWidth * iconSizeFactor,
              color: AppTheme.textBlackColor,
            ),
            SizedBox(width: screenWidth * spacingAfterIconFactor),
          ],
          Expanded(
            child: Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w400,
                fontSize: screenWidth * fontSizeFactor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HealthStatusList extends StatelessWidget {
  const _HealthStatusList({
    required this.screenWidth,
    required this.screenHeight,
    required this.animalsTodoTask,
  });

  final double screenWidth;
  final double screenHeight;
  final List<AnimalsTodoTask> animalsTodoTask;
  @override
  Widget build(BuildContext context) {
    final visibleTasks = animalsTodoTask.take(3).toList();

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: (visibleTasks.isNotEmpty)
            ? visibleTasks
                  .map(
                    (status) => _HealthStatusItem(
                      isCompleted: status.isCompleted,
                      status: status.title,
                      screenWidth: screenWidth,
                      screenHeight: screenHeight,
                    ),
                  )
                  .toList()
            : [
                Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Text(
                    'No health issues detected',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w400,
                      fontSize: getValueForScreenType(
                        context: context,
                        mobile: 11,
                        tablet: 17,
                      ),
                    ),
                  ),
                ),
              ],
      ),
    );
  }
}

class _HealthStatusItem extends StatelessWidget {
  const _HealthStatusItem({
    required this.isCompleted,
    required this.status,
    required this.screenWidth,
    required this.screenHeight,
  });

  final bool isCompleted;
  final String status;
  final double screenWidth;
  final double screenHeight;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: screenHeight * 0.004),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(
            isCompleted ? AssetsPath.checked : AssetsPath.unChecked,
            height: isCompleted ? screenHeight * 0.02 : screenHeight * 0.015,
            fit: BoxFit.cover,
          ),
          SizedBox(width: screenWidth * 0.015),
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                status,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w400,
                  fontSize: screenWidth * 0.025,
                ),
              ),
              SizedBox(height: screenHeight * 0.004),
              Container(
                width: screenWidth * 0.22,
                height: 1,
                color: AppTheme.textBlackColor.withOpacity(0.6),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
