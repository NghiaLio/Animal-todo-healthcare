// ignore_for_file: deprecated_member_use

import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';

import '../../../core/constant/add_new_pet_constants.dart';
import '../bloc/homeBloc.dart';
import '../bloc/homeEvent.dart';
import '../bloc/homeState.dart';
import '../../../core/theme/theme.dart';
import '../../../core/utils/animal_type_utils.dart';
import '../models/animalsModels.dart';
import '../../../widgets/common/app_action_button.dart';
import '../../../widgets/common/custom_snackbar.dart';
import '../widgets/add_new_pets/add_new_pet_app_bar.dart';
import '../widgets/add_new_pets/add_new_pet_header.dart';
import '../widgets/add_new_pets/general_information_form.dart';
import '../widgets/add_new_pets/health_conditions_form.dart';

class AddNewPetScreen extends StatefulWidget {
  const AddNewPetScreen({
    super.key,
    this.initialPet,
    required this.selectedDay,
  });

  final Animal? initialPet;
  final DateTime selectedDay;

  @override
  State<AddNewPetScreen> createState() => _AddNewPetScreenState();
}

class _AddNewPetScreenState extends State<AddNewPetScreen> {
  static const _kVerticalFieldSpacingFactor = 0.006;

  final _formKey = GlobalKey<FormState>();
  AutovalidateMode _autovalidateMode = AutovalidateMode.disabled;

  late final TextEditingController _nameController;
  late final TextEditingController _breedController;
  late final TextEditingController _weightController;
  late final TextEditingController _allergyController;
  late final TextEditingController _dateOfBirthController;
  late String _selectedSex;
  late String _selectedAnimalType;
  late String _selectedBreed;
  String? _selectedImagePath;

  @override
  void initState() {
    super.initState();
    final pet = widget.initialPet;
    _selectedImagePath = pet?.imageUrl;
    _nameController = TextEditingController(text: pet?.name);
    _breedController = TextEditingController(text: pet?.breed);
    _weightController = TextEditingController(
      text: pet != null ? '${pet.weight} Kg' : null,
    );
    _allergyController = TextEditingController(text: pet?.allergies);
    _dateOfBirthController = TextEditingController(
      text: pet != null ? _formatDate(pet.dateOfBirth) : null,
    );
    _selectedSex = pet?.sex ?? 'Female';
    _selectedAnimalType = pet != null ? animalTypeLabel(pet.type) : 'Cat';
    _selectedBreed = pet?.breed ?? 'British';
  }

  @override
  void dispose() {
    FocusManager.instance.primaryFocus?.unfocus();
    _nameController.dispose();
    _breedController.dispose();
    _weightController.dispose();
    _allergyController.dispose();
    _dateOfBirthController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final horizontalPadding = getValueForScreenType<double>(
      context: context,
      mobile: 24.0,
      tablet: screenWidth * 0.15,
    );

    return BlocListener<HomeBloc, HomeState>(
      listener: (context, state) {
        if (state.successMessage != null) {
          CustomSnackbar.show(
            context: context,
            message: state.successMessage!,
            isSuccess: true,
          );
          // If updating a pet, pop twice to return to HomeScreen (exit ProfileDetailScreen and AddNewPetScreen)
          // If adding a new pet, pop once to return to HomeScreen (exit AddNewPetScreen only)
          if (widget.initialPet != null) {
            Navigator.of(context).pop();
            Navigator.of(context).pop();
          } else {
            Navigator.of(context).pop();
          }
        }
        if (state.errorMessage != null) {
          CustomSnackbar.show(
            context: context,
            message: state.errorMessage!,
            isSuccess: false,
          );
        }
      },
      child: Scaffold(
        backgroundColor: AppTheme.backgroundColor,
        body: GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: () => FocusScope.of(context).unfocus(),
          child: SafeArea(
            child: Column(
              children: [
                AddNewPetAppBar(isEdit: widget.initialPet != null),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: horizontalPadding,
                      vertical: 8.0,
                    ),
                    child: Stack(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: AppTheme.secondBackgroundColor,
                            borderRadius: BorderRadius.circular(26),
                          ),
                          padding: EdgeInsets.all(screenWidth * 0.02),
                          child: Container(
                            margin: EdgeInsets.only(
                              bottom: screenHeight * 0.007,
                            ),
                            decoration: BoxDecoration(
                              color: AppTheme.backgroundColor,
                              borderRadius: BorderRadius.circular(22),
                            ),
                            child: Padding(
                              padding: EdgeInsets.only(
                                top: getValueForScreenType(
                                  context: context,
                                  mobile: screenHeight * 0.1 + 5,
                                  tablet: screenHeight * 0.12 + 5,
                                ),
                                left: screenWidth * 0.05,
                                right: screenWidth * 0.05,
                              ),
                              child: SingleChildScrollView(
                                physics: const BouncingScrollPhysics(),
                                child: Form(
                                  key: _formKey,
                                  autovalidateMode: _autovalidateMode,
                                  child: Column(
                                    children: [
                                      _buildSectionTitle(
                                        'General information',
                                        screenWidth,
                                      ),
                                      GeneralInformationForm(
                                        nameController: _nameController,
                                        breedController: _breedController,
                                        weightController: _weightController,
                                        dateOfBirthController:
                                            _dateOfBirthController,
                                        selectedSex: _selectedSex,
                                        selectedAnimalType: _selectedAnimalType,
                                        selectedBreed: _selectedBreed,
                                        onSexChanged: (value) {
                                          if (value != null) {
                                            setState(
                                              () => _selectedSex = value,
                                            );
                                          }
                                        },
                                        onAnimalTypeChanged: (value) {
                                          if (value != null) {
                                            setState(
                                              () => _selectedAnimalType = value,
                                            );
                                          }
                                        },
                                        onBreedChanged: (value) {
                                          if (value != null) {
                                            setState(
                                              () => _selectedBreed = value,
                                            );
                                            _breedController.text = value;
                                          }
                                        },
                                        onDateOfBirthTap:
                                            _showDateOfBirthPicker,
                                        screenWidth: screenWidth,
                                        screenHeight: screenHeight,
                                      ),
                                      SizedBox(
                                        height:
                                            screenHeight *
                                            _kVerticalFieldSpacingFactor,
                                      ),
                                      _buildSectionTitle(
                                        'Health Conditions',
                                        screenWidth,
                                      ),
                                      HealthConditionsForm(
                                        allergyController: _allergyController,
                                        screenWidth: screenWidth,
                                        screenHeight: screenHeight,
                                      ),
                                      const SizedBox(height: 10),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        AddNewPetHeader(
                          imagePath: _selectedImagePath,
                          onCameraTap: _pickImage,
                        ),
                      ],
                    ),
                  ),
                ),
                Center(
                  child: AppActionButton(
                    label: 'Save',
                    icon: null,
                    width: screenWidth * 0.34,
                    padding: EdgeInsets.symmetric(
                      vertical: screenHeight * 0.005,
                    ),
                    borderRadius: 50,
                    onTap: _saveAnimal,
                    textStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppTheme.textWhiteColor,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, double screenWidth) {
    return Row(
      children: [
        const Expanded(
          child: SizedBox(height: 1, child: ColoredBox(color: Colors.black26)),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.02),
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontSize: getValueForScreenType(
                context: context,
                mobile: 22,
                tablet: 30,
              ),
              fontWeight: FontWeight.w700,
              color: AppTheme.textBlackColor,
            ),
          ),
        ),
        const Expanded(
          child: SizedBox(height: 1, child: ColoredBox(color: Colors.black26)),
        ),
      ],
    );
  }

  Future<void> _showDateOfBirthPicker() async {
    final now = DateTime.now();
    final initialDate = _parseInputDate(_dateOfBirthController.text) ?? now;
    var tempSelectedDate = initialDate;

    final didConfirm = await showCupertinoModalPopup<bool>(
      context: context,
      builder: (context) {
        return Container(
          height: getValueForScreenType(
            context: context,
            mobile: 300,
            tablet: 450,
          ),
          decoration: const BoxDecoration(
            color: AppTheme.backgroundColor,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            children: [
              Container(
                height: getValueForScreenType(
                  context: context,
                  mobile: 48,
                  tablet: 52,
                ),
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: AppTheme.textBlackColor.withOpacity(0.15),
                    ),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CupertinoButton(
                      padding: EdgeInsets.zero,
                      onPressed: () => Navigator.of(context).pop(false),
                      child: Text(
                        'Cancel',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppTheme.textBlackColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    CupertinoButton(
                      padding: EdgeInsets.zero,
                      onPressed: () => Navigator.of(context).pop(true),
                      child: Text(
                        'Done',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppTheme.primaryColor,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: CupertinoTheme(
                  data: CupertinoThemeData(
                    primaryColor: AppTheme.primaryColor,
                    textTheme: CupertinoTextThemeData(
                      dateTimePickerTextStyle: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(
                            color: AppTheme.textBlackColor,
                            fontWeight: FontWeight.w600,
                            fontSize: 24,
                          ),
                    ),
                  ),
                  child: CupertinoDatePicker(
                    mode: CupertinoDatePickerMode.date,
                    initialDateTime: initialDate,
                    minimumDate: DateTime(2000),
                    maximumDate: now,
                    onDateTimeChanged: (value) {
                      tempSelectedDate = value;
                    },
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );

    if (!mounted || didConfirm != true) {
      return;
    }

    _dateOfBirthController.text = _formatDate(tempSelectedDate);
  }

  DateTime? _parseInputDate(String value) {
    final parts = value.split('/');
    if (parts.length != 3) {
      return null;
    }

    final day = int.tryParse(parts[0]);
    final month = int.tryParse(parts[1]);
    final shortYear = int.tryParse(parts[2]);
    if (day == null || month == null || shortYear == null) {
      return null;
    }

    final fullYear = shortYear >= 70 ? 1900 + shortYear : 2000 + shortYear;
    try {
      return DateTime(fullYear, month, day);
    } catch (_) {
      return null;
    }
  }

  Future<void> _pickImage() async {
    final imagePicker = ImagePicker();
    final pickedFile = await imagePicker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );
    if (pickedFile == null) {
      return;
    }

    final imagePath = await _saveImageToAppData(pickedFile);
    if (!mounted) return;

    setState(() {
      _selectedImagePath = imagePath;
    });
  }

  Future<String> _saveImageToAppData(XFile pickedFile) async {
    final appDir = await getApplicationDocumentsDirectory();
    final imagesDir = Directory(path.join(appDir.path, 'pet_images'));
    if (!await imagesDir.exists()) {
      await imagesDir.create(recursive: true);
    }

    final savedImagePath = path.join(
      imagesDir.path,
      'pet_${DateTime.now().millisecondsSinceEpoch}${path.extension(pickedFile.path)}',
    );

    final savedFile = await File(pickedFile.path).copy(savedImagePath);
    return savedFile.path;
  }

  Future<void> _saveAnimal() async {
    final isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid) {
      if (_autovalidateMode != AutovalidateMode.onUserInteraction) {
        setState(() {
          _autovalidateMode = AutovalidateMode.onUserInteraction;
        });
      }
      return;
    }

    final breedValue = _breedController.text.trim().isEmpty
        ? AddNewPetDefaults.defaultBreed
        : _breedController.text.trim();
    final animal = Animal(
      id: widget.initialPet?.id ?? 0,
      name: _nameController.text.trim(),
      sex: _selectedSex,
      imageUrl: _selectedImagePath ?? widget.initialPet?.imageUrl ?? '',
      type: animalTypeFromLabel(_selectedAnimalType),
      breed: breedValue,
      dateOfBirth:
          _parseInputDate(_dateOfBirthController.text) ?? DateTime.now(),
      weight:
          double.tryParse(_normalizeWeightInput(_weightController.text)) ?? 0,
      allergies: _allergyController.text.trim().isEmpty
          ? 'None'
          : _allergyController.text.trim(),
      createdAt:
          widget.initialPet?.createdAt ??
          DateTime(
            widget.selectedDay.year,
            widget.selectedDay.month,
            widget.selectedDay.day,
          ),
    );

    if (widget.initialPet != null && widget.initialPet!.id != 0) {
      context.read<HomeBloc>().add(UpdateAnimalEvent(animal: animal));
    } else {
      context.read<HomeBloc>().add(AddAnimalEvent(animal: animal));
    }
  }

  String _formatDate(DateTime dateTime) {
    final day = dateTime.day.toString().padLeft(2, '0');
    final month = dateTime.month.toString().padLeft(2, '0');
    final year = (dateTime.year % 100).toString().padLeft(2, '0');
    return '$day/$month/$year';
  }

  String _normalizeWeightInput(String value) {
    return value.replaceAll(',', '.').replaceAll(RegExp(r'[^0-9\.]'), '');
  }
}
