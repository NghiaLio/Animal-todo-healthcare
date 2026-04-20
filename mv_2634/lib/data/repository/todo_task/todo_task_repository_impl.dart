import 'package:sqflite/sqflite.dart';
import 'package:mv_2634/core/database/createTable.dart';
import 'package:mv_2634/models/animalsTodoTask.dart';
import 'todo_task_repository.dart';

class TodoTaskRepositoryImpl implements TodoTaskRepository {
  final DatabaseHelper databaseHelper;

  TodoTaskRepositoryImpl({required this.databaseHelper});

  @override
  Future<int> insertTodoTask(int animalId, AnimalsTodoTask task) async {
    final db = await databaseHelper.database;
    return await db.insert(
      tableAnimalTodoTasks,
      _todoTaskToMap(animalId, task),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<List<AnimalsTodoTask>> fetchTodoTasks(int animalId) async {
    final db = await databaseHelper.database;
    final maps = await db.query(
      tableAnimalTodoTasks,
      where: '$columnAnimalForeignKey = ?',
      whereArgs: [animalId],
    );

    return maps.map(_todoTaskFromMap).toList();
  }

  @override
  Future<List<AnimalsTodoTask>> fetchTodoTasksByDay(
    int animalId,
    DateTime day,
  ) async {
    final db = await databaseHelper.database;
    final start = DateTime(day.year, day.month, day.day);
    final end = start.add(const Duration(days: 1));
    final maps = await db.query(
      tableAnimalTodoTasks,
      where:
          '$columnAnimalForeignKey = ? AND $columnDueDate >= ? AND $columnDueDate < ?',
      whereArgs: [animalId, start.toIso8601String(), end.toIso8601String()],
      orderBy: '$columnTaskId DESC',
    );

    return maps.map(_todoTaskFromMap).toList();
  }

  @override
  Future<int> updateTodoTask(int taskId, AnimalsTodoTask task) async {
    final db = await databaseHelper.database;
    return await db.update(
      tableAnimalTodoTasks,
      {
        columnTitle: task.title,
        columnDueDate: task.dueDate.toIso8601String(),
        columnIsCompleted: task.isCompleted ? 1 : 0,
      },
      where: '$columnTaskId = ?',
      whereArgs: [taskId],
    );
  }

  @override
  Future<int> deleteTodoTask(int taskId) async {
    final db = await databaseHelper.database;
    return await db.delete(
      tableAnimalTodoTasks,
      where: '$columnTaskId = ?',
      whereArgs: [taskId],
    );
  }

  @override
  Future<int> deleteAllTodoTasks(int animalId) async {
    final db = await databaseHelper.database;
    return await db.delete(
      tableAnimalTodoTasks,
      where: '$columnAnimalForeignKey = ?',
      whereArgs: [animalId],
    );
  }

  Map<String, Object?> _todoTaskToMap(int animalId, AnimalsTodoTask task) {
    return {
      columnTaskId: task.taskId,
      columnAnimalForeignKey: animalId,
      columnTitle: task.title,
      columnDueDate: task.dueDate.toIso8601String(),
      columnIsCompleted: task.isCompleted ? 1 : 0,
    };
  }

  AnimalsTodoTask _todoTaskFromMap(Map<String, Object?> map) {
    return AnimalsTodoTask(
      taskId: map[columnTaskId] as int?,
      title: map[columnTitle] as String,
      dueDate: DateTime.parse(map[columnDueDate] as String),
      isCompleted: (map[columnIsCompleted] as int) == 1,
    );
  }
}
