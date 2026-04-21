// ignore_for_file: curly_braces_in_flow_control_structures

import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mv_2634/bloc/todo_schedule/todo_schedule_bloc.dart';
import 'package:mv_2634/bloc/todo_schedule/todo_schedule_event.dart';
import 'todoScreen.dart';
import '../../widgets/common/app_top_bar.dart';
import '../../widgets/common/app_action_button.dart';

import '../../core/theme/theme.dart';
import '../../models/taskTodoSchedule.dart';
import '../../widgets/Todo/info_row_widget.dart';
import '../../widgets/Todo/set_time_card_widget.dart';

class TaskDetailScreen extends StatefulWidget {
  final TodoScheduleItem? task;
  final TypeScreenTodo typeScreenTodo;
  final DateTime selectedDate;

  const TaskDetailScreen({
    super.key,
    required this.task,
    required this.typeScreenTodo,
    required this.selectedDate,
  });

  @override
  State<TaskDetailScreen> createState() => _TaskDetailScreenState();
}

class _TaskDetailScreenState extends State<TaskDetailScreen> {
  late TypeScreenTodo _currentType;
  
  // Controllers for InfoRowWidget
  late TextEditingController _titleController;
  late TextEditingController _ownerController;
  late TextEditingController _locationController;

  // State for SetTimeCardWidget
  late DateTime _selectedDate;
  int _startHour = 8, _startMinute = 0;
  bool _isStartAm = true;
  int _endHour = 9, _endMinute = 0;
  bool _isEndAm = true;

  @override
  void initState() {
    super.initState();
    _currentType = widget.typeScreenTodo;
    
    _titleController = TextEditingController(text: widget.task?.title ?? '');
    _ownerController = TextEditingController(text: widget.task?.owner ?? '');
    _locationController = TextEditingController(text: widget.task?.location ?? '');
    _selectedDate = widget.selectedDate;

    if (widget.task != null) {
      _parseTime(widget.task!.startTime, true);
      _parseTime(widget.task!.endTime, false);
    }
  }

  void _parseTime(String timeStr, bool isStart) {
    try {
      final parts = timeStr.split(':');
      if (parts.length == 2) {
        int h = int.parse(parts[0]);
        int m = int.parse(parts[1]);
        bool am = h < 12;

        if (h == 0) {
          h = 12;
        } else if (h > 12) h -= 12;
        else if (h == 12) am = false;

        if (isStart) {
          _startHour = h; _startMinute = m; _isStartAm = am;
        } else {
          _endHour = h; _endMinute = m; _isEndAm = am;
        }
      }
    } catch (_) {}
  }

  String _formatTo24h(int hour, int minute, bool isAm) {
    int h = hour;
    if (isAm && h == 12) {
      h = 0;
    } else if (!isAm && h < 12) h += 12;
    return '${h.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    _titleController.dispose();
    _ownerController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  String get _appBarTitle {
    switch (_currentType) {
      case TypeScreenTodo.details: return 'Task Details';
      case TypeScreenTodo.edit: return 'Edit Task';
      case TypeScreenTodo.add: return 'Add Task';
    }
  }

  static const List<Color> _availableColors = [
    Color(0xFF7BC71F),
    Color(0xFF45C75E),
    Color(0xFFC7A11F),
    Color(0xFF459CC7),
    Color(0xFFC74545),
    Color(0xFF9C45C7),
  ];

  void _handleSave() {
    Color selectedColor = widget.task?.cardColor ?? 
        _availableColors[Random().nextInt(_availableColors.length)];

    final task = TodoScheduleItem(
      id: widget.task?.id,
      title: _titleController.text,
      owner: _ownerController.text,
      location: _locationController.text,
      date: _selectedDate.toIso8601String().split('T')[0],
      startTime: _formatTo24h(_startHour, _startMinute, _isStartAm),
      endTime: _formatTo24h(_endHour, _endMinute, _isEndAm),
      cardColor: selectedColor,
    );

    if (_currentType == TypeScreenTodo.add) {
      context.read<TodoScheduleBloc>().add(AddTodoScheduleEvent(task));
    } else {
      context.read<TodoScheduleBloc>().add(UpdateTodoScheduleEvent(task, widget.selectedDate.toIso8601String().split('T')[0]));
    }
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: AppTheme.secondBackgroundColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            AppTopBar(
              title: _appBarTitle,
              action: null,
              onBackPressed: () => Navigator.of(context).pop(),
              leadingSlotFactor: 0.09,
            ),
            const SizedBox(height: 10),
            InfoRowWidget(
              label: 'To do',
              value: widget.task?.title ?? '',
              screenWidth: screenWidth,
              typeScreenTodo: _currentType,
              controller: _titleController,
            ),
            InfoRowWidget(
              label: 'Doctor',
              value: widget.task?.owner ?? '',
              screenWidth: screenWidth,
              typeScreenTodo: _currentType,
              controller: _ownerController,
            ),
            InfoRowWidget(
              label: 'Location',
              value: widget.task?.location ?? '',
              screenWidth: screenWidth,
              typeScreenTodo: _currentType,
              controller: _locationController,
            ),
            const SizedBox(height: 12),
            SetTimeCardWidget(
              screenWidth: screenWidth,
              task: widget.task,
              typeScreenTodo: _currentType,
              selectedDate: _selectedDate,
              onDateChanged: (date) => setState(() => _selectedDate = date),
              onStartTimeChanged: (h, m, am) {
                _startHour = h; _startMinute = m; _isStartAm = am;
              },
              onEndTimeChanged: (h, m, am) {
                _endHour = h; _endMinute = m; _isEndAm = am;
              },
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                if (_currentType == TypeScreenTodo.details) ...[
                  AppActionButton(
                    label: 'Share',
                    onTap: () {},
                    width: screenWidth * 0.4,
                    backgroundColor: AppTheme.backgroundButtonColor,
                  ),
                  AppActionButton(
                    label: 'Edit',
                    onTap: () {
                      setState(() {
                        _currentType = TypeScreenTodo.edit;
                      });
                    },
                    width: screenWidth * 0.4,
                    backgroundColor: AppTheme.backgroundButtonColor,
                  ),
                ] else ...[
                  AppActionButton(
                    label: 'Save',
                    onTap: _handleSave,
                    width: screenWidth * 0.85,
                    backgroundColor: AppTheme.backgroundButtonColor,
                  ),
                ],
              ],
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
