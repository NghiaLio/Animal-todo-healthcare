import 'package:flutter/material.dart';
import 'package:numberpicker/numberpicker.dart';

class TimerSelectorWidget extends StatelessWidget {
  final int currentHour;
  final int currentMinute;
  final bool isAm;
  final bool isEditable;
  final ValueChanged<int> onHourChanged;
  final ValueChanged<int> onMinuteChanged;
  final ValueChanged<bool> onAmChanged;

  const TimerSelectorWidget({
    super.key,
    required this.currentHour,
    required this.currentMinute,
    required this.isAm,
    required this.isEditable,
    required this.onHourChanged,
    required this.onMinuteChanged,
    required this.onAmChanged,
  });

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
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
                          int val = currentHour;
                          if (val > 1) {
                            val--;
                          } else {
                            val = 12;
                          }
                          onHourChanged(val);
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
                    value: currentHour,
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
                    onChanged: onHourChanged,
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
                          int val = currentHour;
                          if (val < 12) {
                            val++;
                          } else {
                            val = 1;
                          }
                          onHourChanged(val);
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
                          int val = currentMinute;
                          if (val > 0) {
                            val--;
                          } else {
                            val = 59;
                          }
                          onMinuteChanged(val);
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
                    value: currentMinute,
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
                    onChanged: onMinuteChanged,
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
                          int val = currentMinute;
                          if (val < 59) {
                            val++;
                          } else {
                            val = 0;
                          }
                          onMinuteChanged(val);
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
                      onTap: isEditable ? () => onAmChanged(true) : null,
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
                            color: isAm ? Colors.black : Colors.grey,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: isEditable ? () => onAmChanged(false) : null,
                      child: Container(
                        alignment: Alignment.center,
                        child: Text(
                          "PM",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: !isAm ? Colors.black : Colors.grey,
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
    );
  }
}
