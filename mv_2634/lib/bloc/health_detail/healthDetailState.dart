import 'package:equatable/equatable.dart';
import 'package:mv_2634/models/animalsTodoTask.dart';

class HealthDetailState extends Equatable {
  final int? animalId;
  final DateTime? selectedDay;
  final List<AnimalsTodoTask> todoList;
  final bool isLoading;
  final String? errorMessage;

  const HealthDetailState({
    this.animalId,
    this.selectedDay,
    this.todoList = const [],
    this.isLoading = false,
    this.errorMessage,
  });

  @override
  List<Object?> get props => [
    animalId,
    selectedDay,
    todoList,
    isLoading,
    errorMessage,
  ];

  HealthDetailState copyWith({
    int? animalId,
    DateTime? selectedDay,
    List<AnimalsTodoTask>? todoList,
    bool? isLoading,
    String? errorMessage,
  }) {
    return HealthDetailState(
      animalId: animalId ?? this.animalId,
      selectedDay: selectedDay ?? this.selectedDay,
      todoList: todoList ?? this.todoList,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}
