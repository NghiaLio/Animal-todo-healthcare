import 'dart:developer';
import 'package:timezone/timezone.dart' as tz;

import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/notification_repository.dart';
import '../../../core/utils/notificationService.dart';
import '../models/notificationItem.dart';
import 'notification_event.dart';
import 'notification_state.dart';

class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  final NotificationRepository notificationRepository;

  NotificationBloc({required this.notificationRepository})
    : super(const NotificationState()) {
    on<LoadNotificationsEvent>(_onLoadNotifications);
    on<AddNotificationEvent>(_onAddNotification);
    on<UpdateNotificationEvent>(_onUpdateNotification);
    on<DeleteNotificationEvent>(_onDeleteNotification);
  }

  Future<void> _onLoadNotifications(
    LoadNotificationsEvent event,
    Emitter<NotificationState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    try {
      final notifications = await notificationRepository.getNotifications();
      final groups = NotificationGroupModel.fromList(notifications);
      emit(state.copyWith(notificationGroups: groups, isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  Future<void> _onAddNotification(
    AddNotificationEvent event,
    Emitter<NotificationState> emit,
  ) async {
    try {
      final id = await notificationRepository.insertNotification(
        event.notification,
      );

      // Schedule the notification
      final notificationWithId = event.notification.copyWith(id: id);
      await _scheduleLocalNotification(notificationWithId);

      final notifications = await notificationRepository.getNotifications();
      final groups = NotificationGroupModel.fromList(notifications);
      emit(
        state.copyWith(
          notificationGroups: groups,
          successMessage: 'Notification added successfully',
        ),
      );
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString()));
    }
  }

  Future<void> _onUpdateNotification(
    UpdateNotificationEvent event,
    Emitter<NotificationState> emit,
  ) async {
    try {
      await notificationRepository.updateNotification(event.notification);

      // Reschedule (Cancel old and set new - use the same ID)
      await NotificationService.instance.cancelNotification(
        event.notification.id,
      );
      await _scheduleLocalNotification(event.notification);

      final notifications = await notificationRepository.getNotifications();
      final groups = NotificationGroupModel.fromList(notifications);
      emit(
        state.copyWith(
          notificationGroups: groups,
          successMessage: 'Notification updated successfully',
        ),
      );
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString()));
    }
  }

  Future<void> _onDeleteNotification(
    DeleteNotificationEvent event,
    Emitter<NotificationState> emit,
  ) async {
    try {
      await notificationRepository.deleteNotification(event.id);

      // Cancel local notification
      await NotificationService.instance.cancelNotification(event.id);

      final notifications = await notificationRepository.getNotifications();
      final groups = NotificationGroupModel.fromList(notifications);
      emit(
        state.copyWith(
          notificationGroups: groups,
          successMessage: 'Notification deleted successfully',
        ),
      );
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString()));
    }
  }

  Future<void> _scheduleLocalNotification(NotificationItem item) async {
    try {
      // Assuming item.date is in a format like "yyyy-MM-dd"
      // or at least parseable with item.time "HH:mm"
      // If the format is different, we'd need a specific parser.
      // For this example, let's assume standard ISO or similar.
      // Based on the UI, it's "Monday, November 3", we should probably
      // store it in a parseable format in the DB.

      final DateTime date = _parseDate(item.date);
      final List<String> timeParts = item.time.split(':');
      final int hour = int.parse(timeParts[0]);
      final int minute = int.parse(timeParts[1]);

      final scheduledDate = DateTime(
        date.year,
        date.month,
        date.day,
        hour,
        minute,
      );

      final tz.TZDateTime now = tz.TZDateTime.now(tz.local);
      final tz.TZDateTime tzScheduledDate = tz.TZDateTime.from(
        scheduledDate,
        tz.local,
      );
      log('tzScheduledDate: $tzScheduledDate');
      log('now: $now');
      log('now: ${now.timeZoneOffset}');

      if (tzScheduledDate.isAfter(now)) {
        await NotificationService.instance.scheduleNotification(
          id: item.id,
          title: item.title,
          body: "Reminder for yours pet care",
          scheduledDateTime: scheduledDate,
        );
        log("Notification scheduled for: $scheduledDate");
      } else {
        log("Skip scheduling: $scheduledDate is in the past.");
      }
    } catch (e) {
      log("Error scheduling notification: $e");
    }
  }

  DateTime _parseDate(String dateStr) {
    try {
      return DateTime.parse(dateStr);
    } catch (e) {
      return DateTime.now();
    }
  }
}
