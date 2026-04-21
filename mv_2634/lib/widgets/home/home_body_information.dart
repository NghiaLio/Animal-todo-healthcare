part of '../../views/home/homeScreen.dart';

class _HomeBodyInformation extends StatelessWidget {
  const _HomeBodyInformation({
    required this.screenWidth,
    required this.screenHeight,
    required this.animals,
    required this.selectedPetIndex,
    required this.onPetSelected,
    required this.onAddPetPressed,
    required this.formatAnimalType,
    required this.formatDobAndAge,
    required this.selectedDay,
  });

  final double screenWidth;
  final double screenHeight;
  final List<Animal> animals;
  final int selectedPetIndex;
  final ValueChanged<int> onPetSelected;
  final VoidCallback onAddPetPressed;
  final String Function(AnimalType type) formatAnimalType;
  final String Function(DateTime dob) formatDobAndAge;
  final DateTime selectedDay;

  @override
  Widget build(BuildContext context) {
    final selectedPet = animals.isNotEmpty
        ? animals[selectedPetIndex % animals.length]
        : null;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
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
              name: selectedPet?.name ?? 'No Pets',
              onAddPetPressed: onAddPetPressed,
            ),
            SizedBox(height: screenHeight * 0.02),
            animals.isNotEmpty
                ? _PetAvatarList(
                    screenWidth: screenWidth,
                    screenHeight: screenHeight,
                    selectedPetIndex: selectedPetIndex,
                    onPetSelected: onPetSelected,
                    animals: animals,
                  )
                : const Center(child: Text('No pets available')),
            animals.isEmpty
                ? SizedBox(height: screenHeight * 0.02)
                : const SizedBox.shrink(),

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
                      selectedDay: selectedDay,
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
                      selectedDay: selectedDay,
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
