import 'package:equatable/equatable.dart';

abstract class HealthDetailEvent extends Equatable {
  const HealthDetailEvent();

  @override
  List<Object?> get props => [];
}

class LoadTodoTasksEvent extends HealthDetailEvent {
  final int animalId;
  final DateTime selectedDay;

  const LoadTodoTasksEvent({required this.animalId, required this.selectedDay});

  @override
  List<Object?> get props => [animalId, selectedDay];
}

class AddTodoTaskEvent extends HealthDetailEvent {
  final String title;

  const AddTodoTaskEvent({required this.title});

  @override
  List<Object?> get props => [title];
}

class ToggleTodoTaskEvent extends HealthDetailEvent {
  final int index;

  const ToggleTodoTaskEvent({required this.index});

  @override
  List<Object?> get props => [index];
}

class DeleteTodoTaskEvent extends HealthDetailEvent {
  final int index;

  const DeleteTodoTaskEvent({required this.index});

  @override
  List<Object?> get props => [index];
}

class UpdateTodoTaskEvent extends HealthDetailEvent {
  final int index;
  final String newTitle;

  const UpdateTodoTaskEvent({required this.index, required this.newTitle});

  @override
  List<Object?> get props => [index, newTitle];
}
