// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:responsive_builder/responsive_builder.dart';

import '../bloc/health_detail/healthDetailBloc.dart';
import '../bloc/health_detail/healthDetailEvent.dart';
import '../../../core/theme/theme.dart';
import '../models/animalsModels.dart';
import '../../../widgets/common/app_top_bar.dart';

import '../widgets/health_status/health_header.dart';
import '../widgets/health_status/health_information.dart';
import '../widgets/health_status/health_bottom.dart';

class HealthStatusDetailScreen extends StatelessWidget {
  const HealthStatusDetailScreen({
    super.key,
    required this.selectedPet,
    required this.selectedDay,
    this.maxScrollableContentHeightFactor = 1,
  });

  final Animal selectedPet;
  final DateTime selectedDay;
  final double maxScrollableContentHeightFactor;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return BlocProvider(
      create: (_) => HealthDetailBloc()
        ..add(
          LoadTodoTasksEvent(
            animalId: selectedPet.id,
            selectedDay: selectedDay,
          ),
        ),
      child: Scaffold(
        backgroundColor: AppTheme.secondBackgroundColor,
        body: Column(
          children: [
            AppTopBar(
              title: "${selectedPet.name}'s Health Status",
              onBackPressed: () => Navigator.of(context).pop(),
              leadingSlotFactor: getValueForScreenType(
                context: context,
                mobile: 0.09,
                tablet: 0.07,
              ),
            ),
            Expanded(
              child: SizedBox(
                height: screenHeight * maxScrollableContentHeightFactor,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      HealthHeader(
                        screenWidth: screenWidth,
                        onAddPetPressed: () {
                          // Handle add pet pressed
                        },
                      ),
                      HardCodeInformation(
                        screenHeight: screenHeight,
                        screenWidth: screenWidth,
                      ),
                      BottomHealth(
                        screenWidth: screenWidth,
                        screenHeight: screenHeight,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
