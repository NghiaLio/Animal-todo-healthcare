import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constant/assets_path.dart';
import '../../../core/theme/theme.dart';
import '../../../core/utils/animal_type_utils.dart';
import 'add_new_pet_screen.dart';
import '../../../widgets/common/weakDayPicker.dart';
import '../../../core/utils/notificationService.dart';
import '../bloc/homeBloc.dart';
import '../bloc/homeEvent.dart';
import '../bloc/homeState.dart';

import '../widgets/home_body_information.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedPetIndex = 0;
  late DateTime _selectedDay;

  @override
  void initState() {
    super.initState();
    _selectedDay = _normalizeDay(DateTime.now());
    context.read<HomeBloc>().add(LoadAnimalsEvent(selectedDay: _selectedDay));
    _initNotifications();
  }

  Future<void> _initNotifications() async {
    await NotificationService.instance.requestPermission();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: Column(
        children: [
          Container(height: screenHeight * 0.1, color: AppTheme.primaryColor),
          SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: WeekDayPicker(
                    onDaySelected: (date) {
                      final normalizedDate = _normalizeDay(date);
                      setState(() {
                        _selectedDay = normalizedDate;
                        _selectedPetIndex = 0;
                      });
                      context.read<HomeBloc>().add(
                        LoadAnimalsEvent(selectedDay: normalizedDate),
                      );
                    },
                    isAcronym: false,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: SizedBox(child: Image.asset(AssetsPath.group18343)),
                ),
                BlocListener<HomeBloc, HomeState>(
                  listener: (context, state) {
                    // Handle side effects here if needed
                  },
                  child: BlocBuilder<HomeBloc, HomeState>(
                    buildWhen: (previous, current) =>
                        previous.animals != current.animals ||
                        previous.isLoading != current.isLoading,
                    builder: (context, state) {
                      if (state.isLoading) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      final animals = state.animals;

                      return HomeBodyInformation(
                        screenWidth: screenWidth,
                        screenHeight: screenHeight,
                        animals: animals,
                        selectedPetIndex: _selectedPetIndex,
                        onPetSelected: (index) {
                          setState(() => _selectedPetIndex = index);
                        },
                        onAddPetPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) =>
                                  AddNewPetScreen(selectedDay: _selectedDay),
                            ),
                          );
                        },
                        formatAnimalType: animalTypeLabel,
                        formatDobAndAge: _formatDobAndAge,
                        selectedDay: _selectedDay,
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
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

  DateTime _normalizeDay(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }
}
