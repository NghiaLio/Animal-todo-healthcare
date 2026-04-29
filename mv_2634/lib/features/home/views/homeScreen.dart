import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:mv_2634/widgets/common/app_top_bar.dart';
import '../../../core/constant/assets_path.dart';
import '../../../core/theme/theme.dart';
import '../../../core/utils/animal_type_utils.dart';
import '../../notifications/views/notificationsScreen.dart';
import '../../settings/settingScreen.dart';
import 'add_new_pet_screen.dart';
import '../../../widgets/common/weakDayPicker.dart';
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
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final horizontalPadding = getValueForScreenType<double>(
      context: context,
      mobile: 16,
      tablet: 32,
    );

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: Column(
        children: [
          AppTopBar(
            title: '',
            verticalPaddingFactor: 0.05,
            leading: IconButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const NotificationsScreen()),
                );
              },
              icon: Icon(
                Icons.notifications,
                size: getValueForScreenType(
                  context: context,
                  mobile: 30,
                  tablet: 40,
                ),
                color: AppTheme.textWhiteColor,
              ),
            ),
            leadingSlotFactor: 0,
            action: IconButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const SettingScreen()),
                );
              },
              icon: Icon(
                Icons.settings,
                size: getValueForScreenType(
                  context: context,
                  mobile: 30,
                  tablet: 40,
                ),
                color: AppTheme.textWhiteColor,
              ),
            ),
            actionSlotFactor: 0.1,
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: horizontalPadding,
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
                    padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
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
