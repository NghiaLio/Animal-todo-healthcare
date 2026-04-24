import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:responsive_builder/responsive_builder.dart';
import '../../../core/constant/assets_path.dart';
import '../../../core/theme/theme.dart';
import '../models/notificationItem.dart';

import '../../../widgets/common/app_top_bar.dart';
import '../../../widgets/common/app_action_button.dart';
import '../../todo/widgets/set_time_card_widget.dart';
import '../bloc/notification_bloc.dart';
import '../bloc/notification_event.dart';
import '../bloc/notification_state.dart';
import '../../../widgets/common/custom_snackbar.dart';

class AddNotifications extends StatefulWidget {
  final bool isEdit;
  final NotificationItem? notification;

  const AddNotifications({super.key, this.isEdit = false, this.notification});

  @override
  State<AddNotifications> createState() => _AddNotificationsState();
}

class _AddNotificationsState extends State<AddNotifications> {
  final List<dynamic> iconPath = [
    AssetsPath.calendar03,
    AssetsPath.image47, // Assuming paw icon
    AssetsPath.image48, // Assuming pill icon
    AssetsPath.image49, // Assuming siren icon
    AssetsPath.chickenThighs, // Assuming meal icon
  ];

  int _selectedIndex = 1; // Default to second index as per image
  final TextEditingController _titleController = TextEditingController();
  DateTime _selectedDate = DateTime.now();
  String _selectedTime = "00:00";

  @override
  void initState() {
    super.initState();
    if (widget.isEdit && widget.notification != null) {
      _titleController.text = widget.notification!.title;
      _selectedTime = widget.notification!.time;
      try {
        _selectedDate = DateTime.parse(widget.notification!.date);
      } catch (e) {
        _selectedDate = DateTime.now();
      }
      _selectedIndex = iconPath.indexOf(widget.notification!.assetIcon);
      if (_selectedIndex == -1) _selectedIndex = 1;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  bool get _isPastNotification {
    if (!widget.isEdit || widget.notification == null) return false;
    try {
      final now = DateTime.now();
      final timeParts = widget.notification!.time.split(':');
      final notifDate = DateTime.parse(widget.notification!.date);
      final notifDateTime = DateTime(
        notifDate.year,
        notifDate.month,
        notifDate.day,
        int.parse(timeParts[0]),
        int.parse(timeParts[1]),
      );
      return now.isAfter(notifDateTime);
    } catch (e) {
      return false;
    }
  }

  bool _validateInformation(BuildContext context) {
    // Validate title
    if (_titleController.text.trim().isEmpty) {
      CustomSnackbar.show(
        context: context,
        message: 'Please enter a title',
        isSuccess: false,
        duration: const Duration(seconds: 1),
      );
      return false;
    }

    return true;
  }

  void _onSave(BuildContext context) {
    if (!_validateInformation(context)) {
      return;
    }

    final notification = NotificationItem(
      id: widget.isEdit ? widget.notification!.id : 0,
      assetIcon: iconPath[_selectedIndex],
      title: _titleController.text,
      time: _selectedTime,
      date: DateFormat('yyyy-MM-dd').format(_selectedDate),
    );

    if (widget.isEdit) {
      context.read<NotificationBloc>().add(
        UpdateNotificationEvent(notification),
      );
    } else {
      context.read<NotificationBloc>().add(AddNotificationEvent(notification));
    }
  }

  Future<void> _showConfirmDelete() {
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Confirm Delete',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Colors.red,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(
          'Are you sure you want to delete this notification?',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          TextButton(
            onPressed: () {
              context.read<NotificationBloc>().add(
                DeleteNotificationEvent(widget.notification!.id),
              );
              Navigator.pop(context);
            },
            child: Text(
              'Delete',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.red,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // Parse hour and minute for SetTimeCardWidget initial values
    final timeParts = _selectedTime.split(':');
    final int initialHour = int.parse(timeParts[0]);
    final int initialMinute = int.parse(timeParts[1]);

    return BlocListener<NotificationBloc, NotificationState>(
      listener: (context, state) {
        if (state.successMessage != null) {
          CustomSnackbar.show(
            context: context,
            message: state.successMessage!,
            isSuccess: true,
          );
          Navigator.pop(context);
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
        backgroundColor: AppTheme.secondBackgroundColor,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            AppTopBar(
              title: widget.isEdit ? 'Edit Notification' : 'Add Notification',
              leadingSlotFactor: getValueForScreenType(
                context: context,
                mobile: 0.09,
                tablet: 0.07,
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 20,
                ),
                child: Column(
                  children: [
                    // Icon Selection Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        iconPath.length,
                        (index) => _buildIconItem(index, screenWidth),
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Title Input Row
                    Container(
                      height: screenHeight * 0.05,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: screenWidth * 0.25,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: AppTheme.primaryColor,
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(8),
                                bottomLeft: Radius.circular(8),
                              ),
                            ),
                            child: Text(
                              'Title',
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16.0,
                              ),
                              child: TextField(
                                controller: _titleController,
                                decoration: InputDecoration(
                                  hintText: 'Vet Visit',
                                  hintStyle: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(color: Colors.grey),
                                  border: InputBorder.none,
                                ),
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(
                                      color: Colors.black,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Reused SetTimeCardWidget
                    SetTimeCardWidget(
                      screenWidth: screenWidth,
                      showTimeRangeToggle: false,
                      horizontalMargin: 0,
                      title: "Set Time",
                      subTitle: "Set Data",
                      initialDate: _selectedDate,
                      initialStartTime: TimeOfDay(
                        hour: initialHour,
                        minute: initialMinute,
                      ),
                      subTitleIcon: Icons.alarm, // Alarm clock icon
                      onDateChanged: (val) {
                        setState(() => _selectedDate = val);
                      },
                      onStartTimeChanged: (h, m, isAm) {
                        // Convert to 24h format for string storage
                        int hour = h;
                        if (!isAm && h < 12) hour += 12;
                        if (isAm && h == 12) hour = 0;
                        setState(() {
                          _selectedTime =
                              "${hour.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}";
                        });
                      },
                    ),
                    const SizedBox(height: 32),

                    // Bottom Buttons
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (!_isPastNotification)
                            Expanded(
                              child: AppActionButton(
                                label: widget.isEdit ? 'Update' : 'Save',
                                onTap: () => _onSave(context),
                                backgroundColor: AppTheme.backgroundButtonColor,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 5.0,
                                ),
                              ),
                            ),
                          if (widget.isEdit) ...[
                            if (!_isPastNotification) const SizedBox(width: 16),
                            Expanded(
                              child: AppActionButton(
                                label: 'Delete',
                                onTap: _showConfirmDelete,
                                backgroundColor: AppTheme.backgroundButtonColor,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 5.0,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIconItem(int index, double screenWidth) {
    final size = getValueForScreenType(
      context: context,
      mobile: screenWidth * 0.14,
      tablet: screenWidth * 0.1 - 10,
    );
    bool isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: _isPastNotification
          ? null
          : () {
              setState(() {
                _selectedIndex = index;
              });
              log(_selectedIndex.toString());
            },
      child: Container(
        height: size,
        width: size,
        margin: EdgeInsets.symmetric(horizontal: screenWidth * 0.015),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.primaryColor : const Color(0xFF9D8B79),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Image.asset(
          iconPath[index],
          color: Colors.white,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
