// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:mv_2634/views/health_status_detail_screen.dart';
import '../core/constant/assets_path.dart';
import '../core/theme/theme.dart';
import '../core/utils/animal_type_utils.dart';
import '../models/animalsModels.dart';
import 'add_new_pet_screen.dart';
import '../widgets/common/app_action_button.dart';
import '../widgets/common/app_top_bar.dart';
import '../widgets/common/weakDayPicker.dart';
import '../data/mockData.dart';

part '../widgets/home/home_body_information.dart';
part '../widgets/home/pet_header.dart';
part '../widgets/home/pet_avatar_list.dart';
part '../widgets/home/info_card.dart';
part 'profile_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedPetIndex = 0;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final selectedPet = mockAnimals[_selectedPetIndex];

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(backgroundColor: AppTheme.primaryColor),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: WeekDayPicker(
                onDaySelected: (date) {
                  debugPrint('Selected: $date');
                },
                isAcronym: false,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(child: Image.asset(AssetsPath.group18343)),
            ),
            _HomeBodyInformation(
              screenWidth: screenWidth,
              screenHeight: screenHeight,
              selectedPetName: selectedPet.name,
              selectedPet: selectedPet,
              selectedPetIndex: _selectedPetIndex,
              onPetSelected: (index) {
                setState(() => _selectedPetIndex = index);
              },
              onAddPetPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => AddNewPetScreen(initialPet: selectedPet),
                  ),
                );
              },
              formatAnimalType: animalTypeLabel,
              formatDobAndAge: _formatDobAndAge,
            ),
          ],
        ),
      ),
    );
  }

  String _formatDobAndAge(DateTime dob) {
    final now = DateTime.now();
    var age = now.year - dob.year;
    final isBeforeBirthday =
        now.month < dob.month || (now.month == dob.month && now.day < dob.day);
    if (isBeforeBirthday) {
      age -= 1;
    }

    final day = dob.day.toString().padLeft(2, '0');
    final month = dob.month.toString().padLeft(2, '0');
    final year = (dob.year % 100).toString().padLeft(2, '0');
    return '$day/$month/$year ($age y.o.)';
  }
}
