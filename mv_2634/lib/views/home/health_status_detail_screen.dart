// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mv_2634/bloc/health_detail/healthDetailState.dart';

import '../../bloc/health_detail/healthDetailBloc.dart';
import '../../bloc/health_detail/healthDetailEvent.dart';
import '../../core/constant/assets_path.dart';
import '../../core/theme/theme.dart';
import '../../models/animalsModels.dart';
import '../../widgets/common/app_action_button.dart';
import '../../widgets/common/app_top_bar.dart';

part '../../widgets/home/health_status/health_header.dart';
part '../../widgets/home/health_status/health_information.dart';
part '../../widgets/home/health_status/health_bottom.dart';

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
              leadingSlotFactor: 0.09,
            ),
            Expanded(
              child: SizedBox(
                height: screenHeight * maxScrollableContentHeightFactor,
                child: Column(
                  children: [
                    _HealthHeader(
                      screenWidth: screenWidth,
                      onAddPetPressed: () {
                        // Handle add pet pressed
                      },
                    ),
                    _HardCodeInformation(
                      screenHeight: screenHeight,
                      screenWidth: screenWidth,
                    ),
                    _BottomHealth(
                      screenWidth: screenWidth,
                      screenHeight: screenHeight,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
