import '../../../core/database/createTable.dart';
import '../../../models/taskTodoSchedule.dart';
import 'todo_schedule_repository.dart';

class TodoScheduleRepositoryImpl implements TodoScheduleRepository {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  @override
  Future<List<TodoScheduleItem>> getScheduleByDate(String date) async {
    final db = await _dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query(
      tableTodoSchedule,
      where: '$columnDate = ?',
      whereArgs: [date],
      orderBy: '$columnStartTime ASC',
    );

    return List.generate(maps.length, (i) {
      return TodoScheduleItem.fromJson(maps[i]);
    });
  }

  @override
  Future<int> insertSchedule(TodoScheduleItem item) async {
    final db = await _dbHelper.database;
    return await db.insert(
      tableTodoSchedule,
      item.toJson()..remove('id'), // Ensure id is handled by DB
    );
  }

  @override
  Future<int> updateSchedule(TodoScheduleItem item) async {
    final db = await _dbHelper.database;
    return await db.update(
      tableTodoSchedule,
      item.toJson(),
      where: '$columnScheduleId = ?',
      whereArgs: [item.id],
    );
  }

  @override
  Future<int> deleteSchedule(int id) async {
    final db = await _dbHelper.database;
    return await db.delete(
      tableTodoSchedule,
      where: '$columnScheduleId = ?',
      whereArgs: [id],
    );
  }

  @override
  Future<void> bulkDeleteSchedule(List<int> ids) async {
    final db = await _dbHelper.database;
    final batch = db.batch();
    for (final id in ids) {
      batch.delete(
        tableTodoSchedule,
        where: '$columnScheduleId = ?',
        whereArgs: [id],
      );
    }
    await batch.commit(noResult: true);
  }
}
