import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repository/todoSchedule/todo_schedule_repository.dart';
import '../../data/repository/todoSchedule/todo_schedule_repository_impl.dart';
import 'todo_schedule_event.dart';
import 'todo_schedule_state.dart';

class TodoScheduleBloc extends Bloc<TodoScheduleEvent, TodoScheduleState> {
  final TodoScheduleRepository todoScheduleRepository =
      TodoScheduleRepositoryImpl();

  TodoScheduleBloc() : super(const TodoScheduleState()) {
    on<LoadTodoScheduleEvent>(_onLoadTodoSchedule);
    on<AddTodoScheduleEvent>(_onAddTodoSchedule);
    on<UpdateTodoScheduleEvent>(_onUpdateTodoSchedule);
    on<BulkDeleteTodoScheduleEvent>(_onBulkDeleteTodoSchedule);
  }

  Future<void> _onLoadTodoSchedule(
    LoadTodoScheduleEvent event,
    Emitter<TodoScheduleState> emit,
  ) async {
    try {
      emit(
        state.copyWith(
          isLoading: true,
          errorMessage: null,
          successMessage: null,
        ),
      );
      final schedules = await todoScheduleRepository.getScheduleByDate(
        event.date,
      );
      emit(state.copyWith(schedules: schedules, isLoading: false));
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: 'Failed to load schedule: $e',
        ),
      );
    }
  }

  Future<void> _onAddTodoSchedule(
    AddTodoScheduleEvent event,
    Emitter<TodoScheduleState> emit,
  ) async {
    try {
      await todoScheduleRepository.insertSchedule(event.item);
      final schedules = await todoScheduleRepository.getScheduleByDate(
        event.item.date,
      );

      emit(
        state.copyWith(
          schedules: schedules,
          successMessage: 'Task added successfully',
          errorMessage: null,
        ),
      );
    } catch (e) {
      emit(state.copyWith(errorMessage: 'Failed to add task: $e'));
    }
  }

  Future<void> _onUpdateTodoSchedule(
    UpdateTodoScheduleEvent event,
    Emitter<TodoScheduleState> emit,
  ) async {
    try {
      await todoScheduleRepository.updateSchedule(event.item);
      final schedules = await todoScheduleRepository.getScheduleByDate(
        event.date,
      );

      emit(
        state.copyWith(
          schedules: schedules,
          successMessage: 'Task updated successfully',
          errorMessage: null,
        ),
      );
    } catch (e) {
      emit(state.copyWith(errorMessage: 'Failed to update task: $e'));
    }
  }

  Future<void> _onBulkDeleteTodoSchedule(
    BulkDeleteTodoScheduleEvent event,
    Emitter<TodoScheduleState> emit,
  ) async {
    try {
      await todoScheduleRepository.bulkDeleteSchedule(event.ids);
      final schedules = await todoScheduleRepository.getScheduleByDate(
        event.date,
      );

      emit(
        state.copyWith(
          schedules: schedules,
          successMessage: 'Tasks deleted successfully',
          errorMessage: null,
        ),
      );
    } catch (e) {
      emit(state.copyWith(errorMessage: 'Failed to delete tasks: $e'));
    }
  }
}
