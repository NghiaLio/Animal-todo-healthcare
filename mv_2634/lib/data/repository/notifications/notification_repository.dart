import '../../../models/notificationItem.dart';

abstract class NotificationRepository {
  Future<List<NotificationItem>> getNotifications();
  Future<int> insertNotification(NotificationItem notification);
  Future<int> deleteNotification(int id);
  Future<int> updateNotification(NotificationItem notification);
}
