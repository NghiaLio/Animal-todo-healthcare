import 'package:mv_2634/models/animalsTodoTask.dart';

abstract class TodoTaskRepository {
  Future<int> insertTodoTask(int animalId, AnimalsTodoTask task);
  Future<List<AnimalsTodoTask>> fetchTodoTasks(int animalId);
  Future<List<AnimalsTodoTask>> fetchTodoTasksByDay(int animalId, DateTime day);
  Future<int> updateTodoTask(int taskId, AnimalsTodoTask task);
  Future<int> deleteTodoTask(int taskId);
  Future<int> deleteAllTodoTasks(int animalId);
}
