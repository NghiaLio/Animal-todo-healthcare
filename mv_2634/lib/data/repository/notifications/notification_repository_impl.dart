import '../../../core/database/createTable.dart';
import '../../../models/notificationItem.dart';
import 'notification_repository.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  @override
  Future<List<NotificationItem>> getNotifications() async {
    final db = await _dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query(
      tableNotifications,
      orderBy: '$columnNotificationDate DESC, $columnNotificationTime DESC',
    );

    return List.generate(maps.length, (i) {
      return NotificationItem.fromJson(maps[i]);
    });
  }

  @override
  Future<int> insertNotification(NotificationItem notification) async {
    final db = await _dbHelper.database;
    return await db.insert(
      tableNotifications,
      notification.toJson()..remove('id'),
    );
  }

  @override
  Future<int> deleteNotification(int id) async {
    final db = await _dbHelper.database;
    return await db.delete(
      tableNotifications,
      where: '$columnNotificationId = ?',
      whereArgs: [id],
    );
  }

  @override
  Future<int> updateNotification(NotificationItem notification) async {
    final db = await _dbHelper.database;
    return await db.update(
      tableNotifications,
      notification.toJson(),
      where: '$columnNotificationId = ?',
      whereArgs: [notification.id],
    );
  }
}
