import 'package:flutter/material.dart';
import 'package:numberpicker/numberpicker.dart';
import 'package:responsive_builder/responsive_builder.dart';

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
    final pickerItemHeight = getValueForScreenType(
      context: context,
      mobile: 80.0,
      tablet: 120.0,
    );
    final pickerItemWidth = getValueForScreenType(
      context: context,
      mobile: 70.0,
      tablet: 100.0,
    );
    final pickerContainerHeight = getValueForScreenType(
      context: context,
      mobile: MediaQuery.of(context).size.height * 0.1,
      tablet: MediaQuery.of(context).size.height * 0.12,
    );
    final pickerContainerWidth = getValueForScreenType(
      context: context,
      mobile: MediaQuery.of(context).size.width * 0.2,
      tablet: MediaQuery.of(context).size.width * 0.22,
    );
    final textSize = getValueForScreenType(
      context: context,
      mobile: 48.0,
      tablet: 64.0,
    );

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
                  icon: Icon(
                    Icons.arrow_drop_up,
                    size: getValueForScreenType(
                      context: context,
                      mobile: 40,
                      tablet: 56,
                    ),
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
                  width: pickerContainerWidth,
                  height: pickerContainerHeight,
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
                    itemWidth: pickerItemWidth,
                    itemHeight: pickerItemHeight,
                    textStyle: TextStyle(
                      fontSize: textSize,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                    selectedTextStyle: TextStyle(
                      fontSize: textSize,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                    onChanged: onHourChanged,
                  ),
                ),
                IconButton(
                  icon: Icon(
                    Icons.arrow_drop_down,
                    size: getValueForScreenType(
                      context: context,
                      mobile: 40,
                      tablet: 56,
                    ),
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
              padding: EdgeInsets.symmetric(
                horizontal: getValueForScreenType(
                  context: context,
                  mobile: 12.0,
                  tablet: 20.0,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: getValueForScreenType(
                      context: context,
                      mobile: 8.0,
                      tablet: 12.0,
                    ),
                    height: getValueForScreenType(
                      context: context,
                      mobile: 8.0,
                      tablet: 12.0,
                    ),
                    decoration: const BoxDecoration(
                      color: Colors.grey,
                      shape: BoxShape.circle,
                    ),
                  ),
                  SizedBox(
                    height: getValueForScreenType(
                      context: context,
                      mobile: 16.0,
                      tablet: 24.0,
                    ),
                  ),
                  Container(
                    width: getValueForScreenType(
                      context: context,
                      mobile: 8.0,
                      tablet: 12.0,
                    ),
                    height: getValueForScreenType(
                      context: context,
                      mobile: 8.0,
                      tablet: 12.0,
                    ),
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
                  icon: Icon(
                    Icons.arrow_drop_up,
                    size: getValueForScreenType(
                      context: context,
                      mobile: 40,
                      tablet: 56,
                    ),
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
                  width: pickerContainerWidth,
                  height: pickerContainerHeight,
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
                    itemWidth: pickerItemWidth,
                    itemHeight: pickerItemHeight,
                    textMapper: (numberText) => numberText.padLeft(2, '0'),
                    textStyle: TextStyle(
                      fontSize: textSize,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                    selectedTextStyle: TextStyle(
                      fontSize: textSize,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                    onChanged: onMinuteChanged,
                  ),
                ),
                IconButton(
                  icon: Icon(
                    Icons.arrow_drop_down,
                    size: getValueForScreenType(
                      context: context,
                      mobile: 40,
                      tablet: 56,
                    ),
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
            SizedBox(
              width: getValueForScreenType(
                context: context,
                mobile: 16.0,
                tablet: 24.0,
              ),
            ),
            // AM / PM Toggle
            Container(
              width: getValueForScreenType(
                context: context,
                mobile: MediaQuery.of(context).size.width * 0.15,
                tablet: MediaQuery.of(context).size.width * 0.18,
              ),
              height: pickerContainerHeight,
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
                            fontSize: getValueForScreenType(
                              context: context,
                              mobile: 16,
                              tablet: 28,
                            ),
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
                            fontSize: getValueForScreenType(
                              context: context,
                              mobile: 16,
                              tablet: 28,
                            ),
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
