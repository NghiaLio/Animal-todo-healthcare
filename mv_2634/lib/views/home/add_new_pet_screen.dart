// ignore_for_file: deprecated_member_use

import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mv_2634/core/constant/add_new_pet_constants.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';

import '../../bloc/home/homeBloc.dart';
import '../../bloc/home/homeEvent.dart';
import '../../bloc/home/homeState.dart';
import '../../core/constant/assets_path.dart';
import '../../core/theme/theme.dart';
import '../../core/utils/animal_type_utils.dart';
import '../../models/animalsModels.dart';
import '../../widgets/common/app_action_button.dart';
import '../../widgets/common/custom_back_button.dart';
import '../../widgets/common/custom_snackbar.dart';

part '../../widgets/home/add_new_pets/add_new_pet_app_bar.dart';
part '../../widgets/home/add_new_pets/add_new_pet_header.dart';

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
  static const _kVerticalFieldSpacingFactor = 0.01;
  static const _kLabelSpacingFactor = 0.012;

  final _formKey = GlobalKey<FormState>();
  AutovalidateMode _autovalidateMode = AutovalidateMode.disabled;

  late final TextEditingController _nameController;
  late final TextEditingController _breedController;
  late final TextEditingController _weightController;
  late final TextEditingController _allergyController;
  late final TextEditingController _dateOfBirthController;
  late String _selectedSex;
  late String _selectedAnimalType;
  String? _selectedImagePath;

  static const List<String> _sexOptions = sexOptions;
  static const List<String> _breedOptions = breedOptions;
  final List<String> _animalTypeOptions = animalTypeLabels;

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
  }

  @override
  void dispose() {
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
    return BlocListener<HomeBloc, HomeState>(
      listener: (context, state) {
        if (state.successMessage != null) {
          CustomSnackbar.show(
            context: context,
            message: state.successMessage!,
            isSuccess: true,
          );
          Navigator.of(context).pop();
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
                const _CustomAppBar(),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24.0,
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
                                top: screenHeight * 0.1 + 5,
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
                                      _buildGeneralInformationForm(
                                        screenWidth,
                                        screenHeight,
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
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 24.0,
                                        ),
                                        child: _buildLabeledInput(
                                          label: 'Allergies',
                                          child: TextFormField(
                                            controller: _allergyController,
                                            decoration: _inputDecoration(
                                              hintText: 'Enter allergies',
                                            ),
                                            style: _inputTextStyle(context),
                                            validator: (value) {
                                              if (value != null &&
                                                  value.length > 200) {
                                                return 'Allergies info is too long';
                                              }
                                              return null;
                                            },
                                          ),
                                          screenWidth: screenWidth,
                                          screenHeight: screenHeight,
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        _CustomHeader(
                          imagePath: _selectedImagePath,
                          onCameraTap: _pickImage,
                        ),
                      ],
                    ),
                  ),
                ),
                // SizedBox(height: screenHeight * 0.01),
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
                // SizedBox(height: screenHeight * 0.015),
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
              fontSize: 22,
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

  Widget _buildGeneralInformationForm(double screenWidth, double screenHeight) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        children: [
          _buildLabeledInput(
            label: "Pet's Name",
            child: TextFormField(
              controller: _nameController,
              textCapitalization: TextCapitalization.words,
              decoration: _inputDecoration(hintText: 'Enter pet name'),
              style: _inputTextStyle(context),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Pet name is required';
                }
                return null;
              },
            ),
            screenWidth: screenWidth,
            screenHeight: screenHeight,
          ),
          SizedBox(height: screenHeight * _kVerticalFieldSpacingFactor),
          _buildLabeledInput(
            label: 'Sex',
            child: _buildDropdownField(
              value: _selectedSex,
              items: _sexOptions,
              onChanged: (value) {
                if (value != null) {
                  setState(() => _selectedSex = value);
                }
              },
              screenWidth: screenWidth,
              screenHeight: screenHeight,
            ),
            screenWidth: screenWidth,
            screenHeight: screenHeight,
          ),
          SizedBox(height: screenHeight * _kVerticalFieldSpacingFactor),
          _buildLabeledInput(
            label: 'Animal Type',
            child: _buildDropdownField(
              value: _selectedAnimalType,
              items: _animalTypeOptions,
              onChanged: (value) {
                if (value != null) {
                  setState(() => _selectedAnimalType = value);
                }
              },
              screenWidth: screenWidth,
              screenHeight: screenHeight,
            ),
            screenWidth: screenWidth,
            screenHeight: screenHeight,
          ),
          SizedBox(height: screenHeight * _kVerticalFieldSpacingFactor),
          _buildLabeledInput(
            label: 'Breed',
            child: _buildDropdownField(
              value: _breedController.text,
              items: _breedOptions,
              onChanged: (value) {
                if (value != null) {
                  setState(() => _breedController.text = value);
                }
              },
              screenWidth: screenWidth,
              screenHeight: screenHeight,
            ),
            screenWidth: screenWidth,
            screenHeight: screenHeight,
          ),
          SizedBox(height: screenHeight * _kVerticalFieldSpacingFactor),
          _buildLabeledInput(
            label: 'Date of Birth',
            child: TextFormField(
              controller: _dateOfBirthController,
              readOnly: true,
              onTap: _showDateOfBirthPicker,
              style: _inputTextStyle(context),
              decoration: _inputDecoration(
                hintText: 'Select date of birth',
                suffixIcon: IconButton(
                  onPressed: _showDateOfBirthPicker,
                  icon: const Icon(Icons.calendar_today_rounded),
                  splashRadius: 18,
                ),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Date of birth is required';
                }
                return null;
              },
            ),
            screenWidth: screenWidth,
            screenHeight: screenHeight,
          ),
          SizedBox(height: screenHeight * _kVerticalFieldSpacingFactor),
          _buildLabeledInput(
            label: 'Weight',
            child: TextFormField(
              style: _inputTextStyle(context),
              controller: _weightController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: _inputDecoration(
                suffixText: 'Kg',
                hintText: 'Enter weight',
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Weight is required';
                }
                final weight = double.tryParse(
                  value.replaceAll(RegExp(r'[^0-9\.]'), ''),
                );
                if (weight == null || weight <= 0) {
                  return 'Enter a valid weight';
                }
                return null;
              },
            ),
            screenWidth: screenWidth,
            screenHeight: screenHeight,
          ),
        ],
      ),
    );
  }

  TextStyle? _inputTextStyle(BuildContext context) {
    return Theme.of(context).textTheme.bodySmall?.copyWith(
      fontWeight: FontWeight.w500,
      color: AppTheme.textBlackColor,
    );
  }

  Widget _buildLabeledInput({
    required String label,
    required Widget child,
    required double screenWidth,
    required double screenHeight,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label, style: _fieldLabelStyle(context)),
        SizedBox(height: screenWidth * _kLabelSpacingFactor),
        child,
      ],
    );
  }

  TextStyle? _fieldLabelStyle(BuildContext context) {
    return Theme.of(context).textTheme.bodySmall?.copyWith(
      fontSize: 12,
      color: AppTheme.textBlackColor.withOpacity(0.59),
      fontWeight: FontWeight.w400,
    );
  }

  Widget _buildDropdownField({
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
    required double screenWidth,
    required double screenHeight,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.03,
        vertical: screenHeight * 0.002,
      ),
      decoration: BoxDecoration(
        color: AppTheme.backgroundColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black54, width: 1),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            fontWeight: FontWeight.w500,
            color: AppTheme.textBlackColor,
          ),
          value: items.contains(value) ? value : items.first,
          isExpanded: true,
          isDense: true,
          dropdownColor: AppTheme.backgroundColor,
          borderRadius: BorderRadius.circular(12),
          icon: Icon(
            Icons.keyboard_arrow_down_rounded,
            size: screenWidth * 0.045,
          ),
          items: items
              .map(
                (item) =>
                    DropdownMenuItem<String>(value: item, child: Text(item)),
              )
              .toList(),
          onChanged: onChanged,
        ),
      ),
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
          height: 300,
          decoration: const BoxDecoration(
            color: AppTheme.backgroundColor,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            children: [
              Container(
                height: 48,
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

  InputDecoration _inputDecoration({
    String? suffixText,
    Widget? suffixIcon,
    String? hintText,
  }) {
    return InputDecoration(
      hintText: hintText,
      suffixText: suffixText,
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: AppTheme.backgroundColor,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: AppTheme.textBlackColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: AppTheme.textBlackColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: AppTheme.primaryColor, width: 1.2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.red, width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.red, width: 1.2),
      ),
      errorStyle: const TextStyle(height: 0.8, fontSize: 11),
    );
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

    final animal = Animal(
      id: widget.initialPet?.id ?? 0,
      name: _nameController.text.trim(),
      sex: _selectedSex,
      imageUrl: _selectedImagePath ?? widget.initialPet?.imageUrl ?? '',
      type: animalTypeFromLabel(_selectedAnimalType),
      breed: _breedController.text.trim(),
      dateOfBirth:
          _parseInputDate(_dateOfBirthController.text) ?? DateTime.now(),
      weight:
          double.tryParse(
            _weightController.text.replaceAll(RegExp(r'[^0-9\.]'), ''),
          ) ??
          0,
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
}
