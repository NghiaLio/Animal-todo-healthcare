import 'package:equatable/equatable.dart';
import '../../../models/taskTodoSchedule.dart';

abstract class TodoScheduleEvent extends Equatable {
  const TodoScheduleEvent();

  @override
  List<Object?> get props => [];
}

class LoadTodoScheduleEvent extends TodoScheduleEvent {
  final String date;
  const LoadTodoScheduleEvent(this.date);

  @override
  List<Object?> get props => [date];
}

class AddTodoScheduleEvent extends TodoScheduleEvent {
  final TodoScheduleItem item;
  const AddTodoScheduleEvent(this.item);

  @override
  List<Object?> get props => [item];
}

class UpdateTodoScheduleEvent extends TodoScheduleEvent {
  final TodoScheduleItem item;
  final String date;
  const UpdateTodoScheduleEvent(this.item, this.date);

  @override
  List<Object?> get props => [item, date];
}

class BulkDeleteTodoScheduleEvent extends TodoScheduleEvent {
  final List<int> ids;
  final String date;
  const BulkDeleteTodoScheduleEvent(this.ids, this.date);

  @override
  List<Object?> get props => [ids, date];
}
