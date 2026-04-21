import 'package:equatable/equatable.dart';
import '../../../models/taskTodoSchedule.dart';

class TodoScheduleState extends Equatable {
  final List<TodoScheduleItem> schedules;
  final bool isLoading;
  final String? errorMessage;
  final String? successMessage;

  const TodoScheduleState({
    this.schedules = const [],
    this.isLoading = false,
    this.errorMessage,
    this.successMessage,
  });

  @override
  List<Object?> get props => [
    schedules,
    isLoading,
    errorMessage,
    successMessage,
  ];

  TodoScheduleState copyWith({
    List<TodoScheduleItem>? schedules,
    bool? isLoading,
    String? errorMessage,
    String? successMessage,
  }) {
    return TodoScheduleState(
      schedules: schedules ?? this.schedules,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      successMessage: successMessage ?? this.successMessage,
    );
  }
}
