import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';
import '../../core/theme/theme.dart';

class DayItem {
  final String label;
  final DateTime date;

  const DayItem({required this.label, required this.date});
}

// ─────────────────────────────────────────────
// Helper: tính tuần hiện tại (Mon → Sun)
// ─────────────────────────────────────────────
List<DayItem> getCurrentWeekDays(bool isAcronym) {
  const labels = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  const labelsAcronym = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
  final today = DateTime.now();

  // weekday: 1 = Mon, 7 = Sun
  final monday = today.subtract(Duration(days: today.weekday - 1));

  return List.generate(7, (i) {
    final date = DateTime(monday.year, monday.month, monday.day + i);
    return DayItem(label: isAcronym ? labelsAcronym[i] : labels[i], date: date);
  });
}

// ─────────────────────────────────────────────
// WeekDayPicker Widget
// ─────────────────────────────────────────────
class WeekDayPicker extends StatefulWidget {
  final ValueChanged<DateTime>? onDaySelected;
  final bool isAcronym;

  const WeekDayPicker({super.key, this.onDaySelected, this.isAcronym = false});

  @override
  State<WeekDayPicker> createState() => _WeekDayPickerState();
}

class _WeekDayPickerState extends State<WeekDayPicker> {
  late final List<DayItem> _days;
  late DateTime _selected;

  @override
  void initState() {
    super.initState();
    _days = getCurrentWeekDays(widget.isAcronym);
    // Mặc định chọn hôm nay
    final today = DateTime.now();
    _selected = DateTime(today.year, today.month, today.day);
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  bool _isToday(DateTime date) => _isSameDay(date, DateTime.now());

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: _days.map((day) {
        final isSelected = _isSameDay(day.date, _selected);
        final isToday = _isToday(day.date);

        return GestureDetector(
          onTap: () {
            setState(() => _selected = day.date);
            widget.onDaySelected?.call(day.date);
          },
          child: _DayCell(
            day: day,
            isSelected: isSelected,
            isToday: isToday,
            isAcronym: widget.isAcronym,
          ),
        );
      }).toList(),
    );
  }
}

// ─────────────────────────────────────────────
// Single Day Cell
// ─────────────────────────────────────────────
class _DayCell extends StatelessWidget {
  final DayItem day;
  final bool isSelected;
  final bool isToday;
  final bool isAcronym;

  static const Color _green = AppTheme.primaryColor;

  const _DayCell({
    required this.day,
    required this.isSelected,
    required this.isToday,
    required this.isAcronym,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.only(top: 8),
      decoration: BoxDecoration(
        color: isSelected ? _green : Colors.transparent,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: isSelected ? _green : Colors.transparent,
          width: 3.0,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Day label
          Text(
            day.label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w700,
              fontSize: getValueForScreenType(
                context: context,
                mobile: 15,
                tablet: 20,
              ),
              color: isSelected
                  ? AppTheme.textWhiteColor
                  : AppTheme.textBlackColor,
            ),
          ),
          const SizedBox(height: 6),

          // Date circle
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: getValueForScreenType(
              context: context,
              mobile: 42,
              tablet: 52,
            ),
            height: getValueForScreenType(
              context: context,
              mobile: 42,
              tablet: 52,
            ),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isSelected ? _green : AppTheme.backgroundColor,
              border: Border.all(
                color: isSelected ? AppTheme.backgroundColor : _green,
                width: 4.0,
              ),
            ),
            alignment: Alignment.center,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '${day.date.day}',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    fontSize: getValueForScreenType(
                      context: context,
                      mobile: 17,
                      tablet: 22,
                    ),
                    color: isSelected
                        ? AppTheme.textWhiteColor
                        : AppTheme.textBlackColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
