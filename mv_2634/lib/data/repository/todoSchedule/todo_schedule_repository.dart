import '../../../models/taskTodoSchedule.dart';

abstract class TodoScheduleRepository {
  Future<List<TodoScheduleItem>> getScheduleByDate(String date);
  Future<int> insertSchedule(TodoScheduleItem item);
  Future<int> updateSchedule(TodoScheduleItem item);
  Future<int> deleteSchedule(int id);
  Future<void> bulkDeleteSchedule(List<int> ids);
}
