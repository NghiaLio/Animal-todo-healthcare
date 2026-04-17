part of '../../views/homeScreen.dart';

enum _InfoCardType { profile, healthStatus }

class _InfoCard extends StatelessWidget {
  const _InfoCard({
    required this.screenWidth,
    required this.screenHeight,
    required this.type,
    required this.selectedPet,
    required this.formatAnimalType,
    required this.formatDobAndAge,
  });

  final double screenWidth;
  final double screenHeight;
  final _InfoCardType type;
  final Animal? selectedPet;
  final String Function(AnimalType type) formatAnimalType;
  final String Function(DateTime dob) formatDobAndAge;

  bool get isProfile => type == _InfoCardType.profile;

  void _navigateToDetailScreen(BuildContext context) {
    if (selectedPet != null) {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => isProfile
              ? ProfileDetailScreen(
                  selectedPet: selectedPet!,
                  formatAnimalType: formatAnimalType,
                formatDobAndAge: formatDobAndAge,
              )
            : HealthStatusDetailScreen(selectedPet: selectedPet!),
      ),
    );} else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No pet selected')),
      );
    }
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
                Container(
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
                ),
                if (isProfile)
                  selectedPet != null
                      ? _ProfileInfoList(
                          screenWidth: screenWidth,
                          screenHeight: screenHeight,
                          selectedPet: selectedPet,
                          formatAnimalType: formatAnimalType,
                          formatDobAndAge: formatDobAndAge,
                        )
                      : const Center(
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: 20.0),
                            child: Text('No pet selected'),
                          ),
                        )
                  
                else
                  selectedPet != null
                      ? _HealthStatusList(
                          screenWidth: screenWidth,
                          screenHeight: screenHeight,
                          selectedPetId: selectedPet?.id ?? 0,
                        )
                      : const Center(
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: 20.0),
                            child: Text('No pet selected'),
                          ),
                        ),
                const SizedBox(height: 12),
                Center(
                  child: AppActionButton(
                    label: 'Details',
                    iconAsset: AssetsPath.rightArrow,
                    iconPosition: AppActionButtonIconPosition.trailing,
                    width: screenWidth * 0.3 - 10,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12.0,
                      vertical: 6.0,
                    ),
                    borderRadius: 24,
                    onTap: () => _navigateToDetailScreen(context),
                    textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.textWhiteColor,
                    ),
                  ),
                ),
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
  final Animal? selectedPet;
  final String Function(AnimalType type) formatAnimalType;
  final String Function(DateTime dob) formatDobAndAge;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        children: [
          _ProfileInfoRow(
            label: 'Name',
            value: selectedPet?.name ?? 'Unknown',
            icon: Icons.person,
            screenWidth: screenWidth,
            screenHeight: screenHeight,
          ),
          SizedBox(height: screenHeight * 0.006),
          _ProfileInfoRow(
            label: 'Type',
            value: selectedPet != null ? formatAnimalType(selectedPet!.type) : 'Unknown',
            icon: Icons.pets,
            screenWidth: screenWidth,
            screenHeight: screenHeight,
          ),
          SizedBox(height: screenHeight * 0.006),
          _ProfileInfoRow(
            label: 'Breed',
            value: selectedPet?.breed ?? 'Unknown',
            icon: Icons.info_outline,
            screenWidth: screenWidth,
            screenHeight: screenHeight,
          ),
          SizedBox(height: screenHeight * 0.006),
          _ProfileInfoRow(
            label: 'DOB',
            value: selectedPet != null ? formatDobAndAge(selectedPet!.dateOfBirth) : 'Unknown',
            icon: null,
            screenWidth: screenWidth,
            screenHeight: screenHeight,
          ),
        ],
      ),
    );
  }
}

class _ProfileInfoRow extends StatelessWidget {
  const _ProfileInfoRow({
    required this.label,
    required this.value,
    required this.icon,
    required this.screenWidth,
    required this.screenHeight,
    this.rowHeightFactor = 0.04,
    this.labelWidthFactor = 0.12,
    this.fontSizeFactor = 0.025,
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
    required this.selectedPetId,
  });

  final double screenWidth;
  final double screenHeight;
  final int selectedPetId;

  @override
  Widget build(BuildContext context) {
    final healthStatusList = mockHealthStatus[selectedPetId] ?? [];

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: healthStatusList
            .map(
              (status) => _HealthStatusItem(
                status: status,
                screenWidth: screenWidth,
                screenHeight: screenHeight,
              ),
            )
            .toList(),
      ),
    );
  }
}

class _HealthStatusItem extends StatelessWidget {
  const _HealthStatusItem({
    required this.status,
    required this.screenWidth,
    required this.screenHeight,
  });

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
            AssetsPath.unChecked,
            height: screenHeight * 0.015,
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
