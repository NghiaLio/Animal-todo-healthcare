import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:numberpicker/numberpicker.dart';
import '../../models/taskTodoSchedule.dart';
import '../../views/Todo/todoScreen.dart';
import '../../../core/theme/theme.dart';

class SetTimeCardWidget extends StatefulWidget {
  final double screenWidth;
  final TodoScheduleItem? task;
  final TypeScreenTodo? typeScreenTodo;
  final DateTime? selectedDate;
  final DateTime? initialDate;
  final TimeOfDay? initialStartTime;
  final TimeOfDay? initialEndTime;
  final Function(DateTime)? onDateChanged;
  final Function(int hour, int minute, bool isAm)? onStartTimeChanged;
  final Function(int hour, int minute, bool isAm)? onEndTimeChanged;
  final bool showTimeRangeToggle;
  final String title;
  final String subTitle;
  final IconData subTitleIcon;

  const SetTimeCardWidget({
    super.key,
    required this.screenWidth,
    this.task,
    this.typeScreenTodo,
    this.selectedDate,
    this.initialDate,
    this.initialStartTime,
    this.initialEndTime,
    this.onDateChanged,
    this.onStartTimeChanged,
    this.onEndTimeChanged,
    this.showTimeRangeToggle = true,
    this.title = "Set Time",
    this.subTitle = "Set Time",
    this.subTitleIcon = Icons.alarm_add_outlined,
    this.horizontalMargin = 24.0,
  });

  final double horizontalMargin;

  @override
  State<SetTimeCardWidget> createState() => _SetTimeCardWidgetState();
}

class _SetTimeCardWidgetState extends State<SetTimeCardWidget> {
  bool _isStartTime = true;
  late DateTime _selectedDate;

  // Start Time state
  int _startHour = 7;
  int _startMinute = 0;
  bool _isStartAm = true;

  // End Time state
  int _endHour = 8;
  int _endMinute = 0;
  bool _isEndAm = true;

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.initialDate ?? widget.selectedDate ?? DateTime.now();
    if (widget.task != null) {
      _parseTime(widget.task!.startTime, true);
      _parseTime(widget.task!.endTime, false);
    } else {
      if (widget.initialStartTime != null) {
        _setInitialTime(widget.initialStartTime!, true);
      }
      if (widget.initialEndTime != null) {
        _setInitialTime(widget.initialEndTime!, false);
      }
    }
  }

  void _setInitialTime(TimeOfDay time, bool isStart) {
    int h = time.hour;
    int m = time.minute;
    bool am = h < 12;

    if (h == 0) {
      h = 12;
    } else if (h > 12) {
      h -= 12;
    } else if (h == 12) {
      am = false;
    }

    if (isStart) {
      _startHour = h;
      _startMinute = m;
      _isStartAm = am;
    } else {
      _endHour = h;
      _endMinute = m;
      _isEndAm = am;
    }
  }

  void _parseTime(String timeStr, bool isStart) {
    try {
      final parts = timeStr.split(':');
      if (parts.length == 2) {
        int h = int.parse(parts[0]);
        int m = int.parse(parts[1]);
        bool am = h < 12;

        // Convert 24h to 12h for the picker
        if (h == 0) {
          h = 12;
        } else if (h > 12) {
          h -= 12;
        } else if (h == 12) {
          am = false;
        }

        if (isStart) {
          _startHour = h;
          _startMinute = m;
          _isStartAm = am;
        } else {
          _endHour = h;
          _endMinute = m;
          _isEndAm = am;
        }
      }
    } catch (e) {
      debugPrint('Error parsing time: $e');
    }
  }

  // Getters for current active time
  int get _currentHour => _isStartTime ? _startHour : _endHour;
  int get _currentMinute => _isStartTime ? _startMinute : _endMinute;
  bool get _isAm => _isStartTime ? _isStartAm : _isEndAm;

  void _updateCurrentHour(int value) {
    setState(() {
      if (_isStartTime) {
        _startHour = value;
        widget.onStartTimeChanged?.call(_startHour, _startMinute, _isStartAm);
      } else {
        _endHour = value;
        widget.onEndTimeChanged?.call(_endHour, _endMinute, _isEndAm);
      }
    });
  }

  void _updateCurrentMinute(int value) {
    setState(() {
      if (_isStartTime) {
        _startMinute = value;
        widget.onStartTimeChanged?.call(_startHour, _startMinute, _isStartAm);
      } else {
        _endMinute = value;
        widget.onEndTimeChanged?.call(_endHour, _endMinute, _isEndAm);
      }
    });
  }

  void _updateCurrentAm(bool value) {
    setState(() {
      if (_isStartTime) {
        _isStartAm = value;
        widget.onStartTimeChanged?.call(_startHour, _startMinute, _isStartAm);
      } else {
        _isEndAm = value;
        widget.onEndTimeChanged?.call(_endHour, _endMinute, _isEndAm);
      }
    });
  }

  void _showCupertinoDatePicker() {
    showCupertinoModalPopup(
      context: context,
      builder: (BuildContext context) => Container(
        height: 250,
        color: CupertinoColors.systemBackground.resolveFrom(context),
        child: Column(
          children: [
            Container(
              height: 45,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: CupertinoColors.secondarySystemBackground.resolveFrom(
                  context,
                ),
                border: const Border(
                  bottom: BorderSide(color: Colors.grey, width: 0.5),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CupertinoButton(
                    padding: EdgeInsets.zero,
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Cancel'),
                  ),
                  CupertinoButton(
                    padding: EdgeInsets.zero,
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Done'),
                  ),
                ],
              ),
            ),
            Expanded(
              child: CupertinoDatePicker(
                mode: CupertinoDatePickerMode.date,
                initialDateTime: _selectedDate,
                onDateTimeChanged: (DateTime newDate) {
                  setState(() {
                    _selectedDate = newDate;
                  });
                  widget.onDateChanged?.call(newDate);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    bool isEditable = widget.typeScreenTodo != TypeScreenTodo.details;
    String formattedDate = DateFormat('EEEE, MMMM d').format(_selectedDate);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: widget.horizontalMargin),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.backgroundButtonColor.withOpacity(0.95),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Text(
              widget.title,
              style: const TextStyle(
                color: AppTheme.textWhiteColor,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              CircleAvatar(
                backgroundColor: Colors.white,
                radius: 12,
                child: Icon(
                  widget.subTitleIcon,
                  size: 16,
                  color: Colors.black,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                widget.subTitle,
                style: TextStyle(
                  color: AppTheme.textWhiteColor.withOpacity(0.9),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          if (widget.showTimeRangeToggle) ...[
            const SizedBox(height: 10),
            // Start / End time toggle (Tab Bar style)
            Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _isStartTime = true),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: _isStartTime
                            ? AppTheme.primaryColor
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        "Start time",
                        style: TextStyle(
                          color: AppTheme.textBlackColor,
                          fontWeight: _isStartTime
                              ? FontWeight.bold
                              : FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _isStartTime = false),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: !_isStartTime
                            ? AppTheme.primaryColor
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        "End time",
                        style: TextStyle(
                          color: AppTheme.textBlackColor,
                          fontWeight: !_isStartTime
                              ? FontWeight.bold
                              : FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          ],
          const SizedBox(height: 12),
          // Date selection
          GestureDetector(
            onTap: isEditable ? _showCupertinoDatePicker : null,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              alignment: Alignment.center,
              child: Text(
                formattedDate,
                style: const TextStyle(
                  color: AppTheme.textBlackColor,
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
            ),
          ),
          // Big Time Picker
          IgnorePointer(
            ignoring: !isEditable,
            child: Opacity(
              opacity: isEditable ? 1.0 : 0.8,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Hours Column
                  Column(
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.arrow_drop_up,
                          size: 40,
                          color: Colors.black,
                        ),
                        padding: EdgeInsets.zero,
                        onPressed: isEditable
                            ? () {
                                int val = _currentHour;
                                if (val > 1) {
                                  val--;
                                } else {
                                  val = 12;
                                }
                                _updateCurrentHour(val);
                              }
                            : null,
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.2,
                        height: MediaQuery.of(context).size.height * 0.1,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        alignment: Alignment.center,
                        child: NumberPicker(
                          value: _currentHour,
                          minValue: 1,
                          maxValue: 12,
                          itemCount: 1,
                          itemWidth: 70,
                          itemHeight: 80,
                          textStyle: const TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                          selectedTextStyle: const TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                          onChanged: (value) => _updateCurrentHour(value),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.arrow_drop_down,
                          size: 40,
                          color: Colors.black,
                        ),
                        padding: EdgeInsets.zero,
                        onPressed: isEditable
                            ? () {
                                int val = _currentHour;
                                if (val < 12) {
                                  val++;
                                } else {
                                  val = 1;
                                }
                                _updateCurrentHour(val);
                              }
                            : null,
                      ),
                    ],
                  ),
                  // Colon
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: Colors.grey,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: Colors.grey,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Minutes Column
                  Column(
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.arrow_drop_up,
                          size: 40,
                          color: Colors.black,
                        ),
                        padding: EdgeInsets.zero,
                        onPressed: isEditable
                            ? () {
                                int val = _currentMinute;
                                if (val > 0) {
                                  val--;
                                } else {
                                  val = 59;
                                }
                                _updateCurrentMinute(val);
                              }
                            : null,
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.2,
                        height: MediaQuery.of(context).size.height * 0.1,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        alignment: Alignment.center,
                        child: NumberPicker(
                          value: _currentMinute,
                          minValue: 0,
                          maxValue: 59,
                          itemCount: 1,
                          itemWidth: 70,
                          itemHeight: 80,
                          textMapper: (numberText) => numberText.padLeft(2, '0'),
                          textStyle: const TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                          selectedTextStyle: const TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                          onChanged: (value) => _updateCurrentMinute(value),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.arrow_drop_down,
                          size: 40,
                          color: Colors.black,
                        ),
                        padding: EdgeInsets.zero,
                        onPressed: isEditable
                            ? () {
                                int val = _currentMinute;
                                if (val < 59) {
                                  val++;
                                } else {
                                  val = 0;
                                }
                                _updateCurrentMinute(val);
                              }
                            : null,
                      ),
                    ],
                  ),
                  const SizedBox(width: 16),
                  // AM / PM Toggle
                  Container(
                    width: MediaQuery.of(context).size.width * 0.15,
                    height: MediaQuery.of(context).size.height * 0.1,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: isEditable ? () => _updateCurrentAm(true) : null,
                            child: Container(
                              alignment: Alignment.center,
                              decoration: const BoxDecoration(
                                border: Border(
                                  bottom: BorderSide(color: Colors.grey, width: 1),
                                ),
                              ),
                              child: Text(
                                "AM",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: _isAm ? Colors.black : Colors.grey,
                                  letterSpacing: 1.2,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: isEditable ? () => _updateCurrentAm(false) : null,
                            child: Container(
                              alignment: Alignment.center,
                              child: Text(
                                "PM",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: !_isAm ? Colors.black : Colors.grey,
                                  letterSpacing: 1.2,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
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
}
