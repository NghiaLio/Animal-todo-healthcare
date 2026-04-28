import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:responsive_builder/responsive_builder.dart';
import '../../../core/theme/theme.dart';
import '../models/notificationItem.dart';
import 'package:intl/intl.dart';
import '../../../widgets/common/app_top_bar.dart';
import '../bloc/notification_bloc.dart';
import '../bloc/notification_state.dart';
import 'addNotifications.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: Column(
        children: [
          _buildHeader(context, screenWidth),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: BlocBuilder<NotificationBloc, NotificationState>(
                builder: (context, state) {
                  if (state.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (state.notificationGroups.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.notifications_none_rounded,
                            size: getValueForScreenType(
                              context: context,
                              mobile: 40,
                              tablet: 60,
                            ),
                            color: Colors.grey[300],
                          ),
                          const SizedBox(height: 20),
                          Text(
                            'No notifications yet',
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(
                                  color: Colors.grey[700],
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ],
                      ),
                    );
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    itemCount: state.notificationGroups.length,
                    itemBuilder: (context, index) {
                      return _buildNotificationGroup(
                        context,
                        state.notificationGroups[index],
                        screenWidth,
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, double screenWidth) {
    return AppTopBar(
      title: 'Notifications',
      leadingSlotFactor: getValueForScreenType(
        context: context,
        mobile: 0.09,
        tablet: 0.07,
      ),
      actionSlotFactor: getValueForScreenType(
        context: context,
        mobile: 0.3,
        tablet: 0.2,
      ),

      action: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddNotifications()),
          );
        },
        child: Container(
          width: getValueForScreenType(
            context: context,
            mobile: screenWidth * 0.25,
            tablet: screenWidth * 0.17,
          ),
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(50),
            color: AppTheme.backgroundButtonColor,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Icon(
                Icons.add_circle_outline,
                size: getValueForScreenType(
                  context: context,
                  mobile: 24,
                  tablet: 32,
                ),
                color: Colors.white,
              ),
              Text(
                'Add',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNotificationGroup(
    BuildContext context,
    NotificationGroupModel group,
    double screenWidth,
  ) {
    String displayDate;
    try {
      DateTime date = DateTime.parse(group.date);
      DateTime now = DateTime.now();
      DateTime today = DateTime(now.year, now.month, now.day);
      DateTime yesterday = today.subtract(const Duration(days: 1));

      if (date == today) {
        displayDate = 'Today';
      } else if (date == yesterday) {
        displayDate = 'Yesterday';
      } else {
        displayDate = DateFormat('EEEE, MMMM d').format(date);
      }
    } catch (e) {
      displayDate = group.date;
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Date Header with line
          Row(
            children: [
              Text(
                displayDate,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey[700],
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Container(height: 1, color: Colors.grey.shade300),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Tan Background Container
          // To get the drop shadow visible, we translate or wrap in decorated box
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
            decoration: BoxDecoration(
              color: AppTheme.secondBackgroundColor,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: const Color(
                    0xFFC9AD8A,
                  ), // Slightly darker tan for the shadow effect
                  offset: const Offset(4, 4),
                  blurRadius: 0,
                ),
              ],
            ),
            child: Column(
              children: group.items
                  .map(
                    (item) =>
                        _buildNotificationItem(context, item, screenWidth),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationItem(
    BuildContext context,
    NotificationItem item,
    double screenWidth,
  ) {
    final iconSize = getValueForScreenType(
      context: context,
      mobile: screenWidth * 0.08,
      tablet: screenWidth * 0.06,
    );
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                AddNotifications(isEdit: true, notification: item),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: AppTheme.backgroundColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              offset: Offset(4, 4),
              blurRadius: 0,
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Icon Circle
            Container(
              padding: const EdgeInsets.all(10),
              decoration: const BoxDecoration(
                color: AppTheme.backgroundButtonColor,
                shape: BoxShape.circle,
              ),
              child: Image.asset(
                item.assetIcon,
                width: iconSize,
                height: iconSize,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 12),
            // Text Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    item.time,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.black,
                      fontSize: getValueForScreenType(
                        context: context,
                        mobile: 12,
                        tablet: 16,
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
