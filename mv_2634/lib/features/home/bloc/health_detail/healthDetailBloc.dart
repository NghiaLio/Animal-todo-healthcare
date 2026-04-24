import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/database/createTable.dart';
import '../../../../features/todo/data/todo_task/todo_task_repository.dart';
import '../../../../features/todo/data/todo_task/todo_task_repository_impl.dart';
import '../../../../features/todo/models/animalsTodoTask.dart';
import 'healthDetailEvent.dart';
import 'healthDetailState.dart';

class HealthDetailBloc extends Bloc<HealthDetailEvent, HealthDetailState> {
  final TodoTaskRepository todoTaskRepository = TodoTaskRepositoryImpl(
    databaseHelper: DatabaseHelper.instance,
  );

  HealthDetailBloc() : super(const HealthDetailState()) {
    on<LoadTodoTasksEvent>(_onLoadTodoTasks);
    on<AddTodoTaskEvent>(_onAddTodoTask);
    on<ToggleTodoTaskEvent>(_onToggleTodoTask);
    on<DeleteTodoTaskEvent>(_onDeleteTodoTask);
    on<UpdateTodoTaskEvent>(_onUpdateTodoTask);
  }

  Future<void> _onLoadTodoTasks(
    LoadTodoTasksEvent event,
    Emitter<HealthDetailState> emit,
  ) async {
    try {
      emit(
        state.copyWith(
          animalId: event.animalId,
          selectedDay: event.selectedDay,
          isLoading: true,
          errorMessage: null,
        ),
      );
      final todos = await todoTaskRepository.fetchTodoTasksByDay(
        event.animalId,
        event.selectedDay,
      );
      emit(
        state.copyWith(
          animalId: event.animalId,
          selectedDay: event.selectedDay,
          todoList: todos,
          isLoading: false,
          errorMessage: null,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          animalId: event.animalId,
          isLoading: false,
          errorMessage: 'Failed to load todo tasks: $e',
        ),
      );
    }
  }

  Future<void> _onAddTodoTask(
    AddTodoTaskEvent event,
    Emitter<HealthDetailState> emit,
  ) async {
    final animalId = state.animalId;
    final selectedDay = state.selectedDay;
    if (animalId == null || selectedDay == null || state.isLoading) {
      return;
    }

    final title = event.title.trim();
    if (title.isEmpty) {
      return;
    }

    try {
      emit(state.copyWith(isLoading: true, errorMessage: null));
      await todoTaskRepository.insertTodoTask(
        animalId,
        AnimalsTodoTask(
          title: title,
          dueDate: DateTime(
            selectedDay.year,
            selectedDay.month,
            selectedDay.day,
          ),
        ),
      );
      final todos = await todoTaskRepository.fetchTodoTasksByDay(
        animalId,
        selectedDay,
      );
      emit(
        state.copyWith(todoList: todos, isLoading: false, errorMessage: null),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: 'Failed to add todo task: $e',
        ),
      );
    }
  }

  Future<void> _onToggleTodoTask(
    ToggleTodoTaskEvent event,
    Emitter<HealthDetailState> emit,
  ) async {
    final animalId = state.animalId;
    final selectedDay = state.selectedDay;
    if (animalId == null ||
        selectedDay == null ||
        state.isLoading ||
        event.index < 0 ||
        event.index >= state.todoList.length) {
      return;
    }

    final currentTodo = state.todoList[event.index];
    final taskId = currentTodo.taskId;
    if (taskId == null) {
      return;
    }

    try {
      emit(state.copyWith(isLoading: true, errorMessage: null));
      await todoTaskRepository.updateTodoTask(
        taskId,
        currentTodo.copyWith(isCompleted: !currentTodo.isCompleted),
      );
      final todos = await todoTaskRepository.fetchTodoTasksByDay(
        animalId,
        selectedDay,
      );
      emit(
        state.copyWith(todoList: todos, isLoading: false, errorMessage: null),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: 'Failed to update todo task: $e',
        ),
      );
    }
  }

  Future<void> _onDeleteTodoTask(
    DeleteTodoTaskEvent event,
    Emitter<HealthDetailState> emit,
  ) async {
    final animalId = state.animalId;
    final selectedDay = state.selectedDay;
    if (animalId == null ||
        selectedDay == null ||
        state.isLoading ||
        event.index < 0 ||
        event.index >= state.todoList.length) {
      return;
    }

    final taskId = state.todoList[event.index].taskId;
    if (taskId == null) {
      return;
    }

    try {
      emit(state.copyWith(isLoading: true, errorMessage: null));
      await todoTaskRepository.deleteTodoTask(taskId);
      final todos = await todoTaskRepository.fetchTodoTasksByDay(
        animalId,
        selectedDay,
      );
      emit(
        state.copyWith(todoList: todos, isLoading: false, errorMessage: null),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: 'Failed to delete todo task: $e',
        ),
      );
    }
  }

  Future<void> _onUpdateTodoTask(
    UpdateTodoTaskEvent event,
    Emitter<HealthDetailState> emit,
  ) async {
    final animalId = state.animalId;
    final selectedDay = state.selectedDay;
    if (animalId == null ||
        selectedDay == null ||
        state.isLoading ||
        event.index < 0 ||
        event.index >= state.todoList.length) {
      return;
    }

    final currentTodo = state.todoList[event.index];
    final taskId = currentTodo.taskId;
    if (taskId == null) {
      return;
    }

    try {
      emit(state.copyWith(isLoading: true, errorMessage: null));
      await todoTaskRepository.updateTodoTask(
        taskId,
        currentTodo.copyWith(title: event.newTitle),
      );
      final todos = await todoTaskRepository.fetchTodoTasksByDay(
        animalId,
        selectedDay,
      );
      emit(
        state.copyWith(todoList: todos, isLoading: false, errorMessage: null),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: 'Failed to update todo task: $e',
        ),
      );
    }
  }
}
