// ignore_for_file: deprecated_member_use

import 'dart:developer';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'package:flutter_timezone/flutter_timezone.dart';

class Time {
  final int hour;
  final int minute;
  final int second;

  const Time(this.hour, [this.minute = 0, this.second = 0]);
}

enum Day { monday, tuesday, wednesday, thursday, friday, saturday, sunday }

class NotificationService {
  NotificationService._internal();
  static final NotificationService instance = NotificationService._internal();

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  Future<bool>? _permissionRequestInFlight;

  // Default Android notification channel
  static const String _channelId = 'pet_manager_channel';
  static const String _channelName = 'Pet Manager Notifications';
  static const String _channelDescription =
      'Notifications for pet care reminders and schedules';

  /// Initialize the service. Call this once in main() before runApp().
  Future<void> initialize() async {
    tz.initializeTimeZones();
    try {
      final String timeZoneName =
          (await FlutterTimezone.getLocalTimezone()).identifier;
      tz.setLocalLocation(tz.getLocation(timeZoneName));
      log("Local timezone: $timeZoneName");
    } catch (_) {
      // Fallback in case timezone lookup fails
      tz.setLocalLocation(tz.UTC);
      if (kDebugMode) {
        print('[NotificationService] Failed to set local timezone, using UTC.');
      }
    }

    // Android setup
    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    // iOS / macOS setup
    const DarwinInitializationSettings darwinSettings =
        DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        );

    const InitializationSettings initSettings = InitializationSettings(
      android: androidSettings,
      iOS: darwinSettings,
      macOS: darwinSettings,
    );

    await _plugin.initialize(
      initSettings,
      onDidReceiveNotificationResponse: _onNotificationTap,
      onDidReceiveBackgroundNotificationResponse: _onBackgroundNotificationTap,
    );

    // Create Android notification channel
    await _createAndroidChannel();
  }

  Future<void> _createAndroidChannel() async {
    if (!Platform.isAndroid) return;

    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      _channelId,
      _channelName,
      description: _channelDescription,
      importance: Importance.max,
      playSound: true,
      enableVibration: true,
    );

    await _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(channel);
  }

  // ─────────────────── Permission Handling ───────────────────

  /// Request notification permission on all platforms.
  /// Returns true if granted.
  Future<bool> requestPermission() async {
    // `permission_handler` only supports one active permission request.
    // Reuse the same future when multiple callers request at the same time.
    final inFlight = _permissionRequestInFlight;
    if (inFlight != null) {
      return inFlight;
    }

    final requestFuture = _requestPermissionInternal();
    _permissionRequestInFlight = requestFuture;

    return requestFuture.whenComplete(() {
      _permissionRequestInFlight = null;
    });
  }

  Future<bool> _requestPermissionInternal() async {
    if (Platform.isIOS || Platform.isMacOS) {
      final bool? granted = await _plugin
          .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin
          >()
          ?.requestPermissions(alert: true, badge: true, sound: true);
      return granted ?? false;
    }

    if (Platform.isAndroid) {
      final status = await Permission.notification.request();
      if (status.isGranted) {
        // Also request exact alarm permission on Android 12+
        final exactAlarm = await Permission.scheduleExactAlarm.request();
        if (kDebugMode) {
          print('[NotificationService] Exact alarm permission: $exactAlarm');
        }
      }
      return status.isGranted;
    }

    return true;
  }

  /// Check if notification permission is granted.
  Future<bool> isPermissionGranted() async {
    if (Platform.isAndroid) {
      return await Permission.notification.isGranted;
    }
    if (Platform.isIOS || Platform.isMacOS) {
      final details = await _plugin.getNotificationAppLaunchDetails();
      return details != null;
    }
    return true;
  }

  // ─────────────────── Show Notifications ───────────────────

  /// Show an immediate notification.
  Future<void> showNotification({
    required int id,
    required String title,
    required String body,
    String? payload,
  }) async {
    await _plugin.show(
      id,
      title,
      body,
      _buildNotificationDetails(),
      payload: payload,
    );
  }

  // ─────────────────── Scheduled Notifications ───────────────────

  /// Schedule a notification at a specific [DateTime].
  Future<void> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledDateTime,
    String? payload,
  }) async {
    final tz.TZDateTime tzDateTime = tz.TZDateTime.from(
      scheduledDateTime,
      tz.local,
    );

    await _plugin.zonedSchedule(
      id,
      title,
      body,
      tzDateTime,
      _buildNotificationDetails(),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      payload: payload,
    );
  }

  /// Schedule a daily repeating notification at the given [time].
  Future<void> scheduleDailyNotification({
    required int id,
    required String title,
    required String body,
    required Time time,
    String? payload,
  }) async {
    await _plugin.periodicallyShowWithDuration(
      id,
      title,
      body,
      const Duration(hours: 24),
      _buildNotificationDetails(),
      payload: payload,
    );
  }

  /// Schedule a weekly notification on [day] at [time].
  Future<void> scheduleWeeklyNotification({
    required int id,
    required String title,
    required String body,
    required Day day,
    required Time time,
    String? payload,
  }) async {
    await _plugin.zonedSchedule(
      id,
      title,
      body,
      _nextInstanceOfDayAndTime(day, time),
      _buildNotificationDetails(),
      matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      payload: payload,
    );
  }

  // ─────────────────── Cancel Notifications ───────────────────

  /// Cancel a notification by its [id].
  Future<void> cancelNotification(int id) async {
    await _plugin.cancel(id);
  }

  /// Cancel all scheduled and active notifications.
  Future<void> cancelAllNotifications() async {
    await _plugin.cancelAll();
  }

  // ─────────────────── Private Helpers ───────────────────

  NotificationDetails _buildNotificationDetails() {
    return const NotificationDetails(
      android: AndroidNotificationDetails(
        _channelId,
        _channelName,
        channelDescription: _channelDescription,
        importance: Importance.max,
        priority: Priority.high,
        ticker: 'ticker',
        icon: '@mipmap/ic_launcher',
        playSound: true,
        enableVibration: true,
      ),
      iOS: DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      ),
    );
  }

  tz.TZDateTime _nextInstanceOfDayAndTime(Day day, Time time) {
    tz.TZDateTime scheduledDate = _nextInstanceOfTime(time);
    while (scheduledDate.weekday != _dayToWeekday(day)) {
      scheduledDate = scheduledDate.add(const Duration(days: 1));
    }
    return scheduledDate;
  }

  tz.TZDateTime _nextInstanceOfTime(Time time) {
    final tz.TZDateTime now = tz.TZDateTime.now(tz.local);
    tz.TZDateTime scheduledDate = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      time.hour,
      time.minute,
      time.second,
    );
    if (scheduledDate.isBefore(now)) {
      scheduledDate = scheduledDate.add(const Duration(days: 1));
    }
    return scheduledDate;
  }

  int _dayToWeekday(Day day) {
    switch (day) {
      case Day.monday:
        return DateTime.monday;
      case Day.tuesday:
        return DateTime.tuesday;
      case Day.wednesday:
        return DateTime.wednesday;
      case Day.thursday:
        return DateTime.thursday;
      case Day.friday:
        return DateTime.friday;
      case Day.saturday:
        return DateTime.saturday;
      case Day.sunday:
        return DateTime.sunday;
    }
  }
}

// ─────────────────── Background Callbacks (top-level) ───────────────────

@pragma('vm:entry-point')
void _onNotificationTap(NotificationResponse response) {
  // Handle tap on notification (foreground)
  if (kDebugMode) {
    print('[NotificationService] Notification tapped: ${response.payload}');
  }
}

@pragma('vm:entry-point')
void _onBackgroundNotificationTap(NotificationResponse response) {
  // Handle tap on notification (background / terminated)
  if (kDebugMode) {
    print(
      '[NotificationService] Background notification tapped: ${response.payload}',
    );
  }
}
