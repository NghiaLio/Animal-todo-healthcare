part of '../../views/homeScreen.dart';

class _HomeBodyInformation extends StatelessWidget {
  const _HomeBodyInformation({
    required this.screenWidth,
    required this.screenHeight,
    required this.selectedPetName,
    required this.selectedPet,
    required this.selectedPetIndex,
    required this.onPetSelected,
    required this.onAddPetPressed,
    required this.formatAnimalType,
    required this.formatDobAndAge,
  });

  final double screenWidth;
  final double screenHeight;
  final String selectedPetName;
  final Animal selectedPet;
  final int selectedPetIndex;
  final ValueChanged<int> onPetSelected;
  final VoidCallback onAddPetPressed;
  final String Function(AnimalType type) formatAnimalType;
  final String Function(DateTime dob) formatDobAndAge;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.secondBackgroundColor,
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.only(bottom: 20.0),
        child: Column(
          children: [
            _PetHeader(
              screenWidth: screenWidth,
              screenHeight: screenHeight,
              name: selectedPetName,
              onAddPetPressed: onAddPetPressed,
            ),
            SizedBox(height: screenHeight * 0.02),
            _PetAvatarList(
              screenWidth: screenWidth,
              screenHeight: screenHeight,
              selectedPetIndex: selectedPetIndex,
              onPetSelected: onPetSelected,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                children: [
                  Expanded(
                    child: _InfoCard(
                      screenWidth: screenWidth,
                      screenHeight: screenHeight,
                      type: _InfoCardType.profile,
                      selectedPet: selectedPet,
                      formatAnimalType: formatAnimalType,
                      formatDobAndAge: formatDobAndAge,
                    ),
                  ),
                  SizedBox(width: screenWidth * 0.02 - 2),
                  Expanded(
                    child: _InfoCard(
                      screenWidth: screenWidth,
                      screenHeight: screenHeight,
                      type: _InfoCardType.healthStatus,
                      selectedPet: selectedPet,
                      formatAnimalType: formatAnimalType,
                      formatDobAndAge: formatDobAndAge,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
