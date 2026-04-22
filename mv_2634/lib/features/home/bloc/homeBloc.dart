import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/database/createTable.dart';
import '../data/animal_repository.dart';
import '../data/animal_repository_impl.dart';
import '../../todo/data/todo_task/todo_task_repository.dart';
import '../../todo/data/todo_task/todo_task_repository_impl.dart';
import 'homeState.dart';

import 'package:mv_2634/features/home/bloc/homeEvent.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final AnimalRepository animalRepository = AnimalRepositoryImpl(
    databaseHelper: DatabaseHelper.instance,
  );
  final TodoTaskRepository todoTaskRepository = TodoTaskRepositoryImpl(
    databaseHelper: DatabaseHelper.instance,
  );
  HomeBloc()
    : super(HomeState(animals: const [], selectedDay: DateTime.now())) {
    on<LoadAnimalsEvent>(_onLoadAnimals);
    on<AddAnimalEvent>(_onAddAnimal);
    on<UpdateAnimalEvent>(_onUpdateAnimal);
  }

  Future<void> _onLoadAnimals(
    LoadAnimalsEvent event,
    Emitter<HomeState> emit,
  ) async {
    try {
      emit(
        state.copyWith(
          isLoading: true,
          errorMessage: null,
          selectedDay: event.selectedDay,
          clearSuccessMessage: true,
        ),
      );
      final animals = await animalRepository.fetchAnimals(
        selectedDay: event.selectedDay,
      );
      emit(
        state.copyWith(
          animals: animals,
          selectedDay: event.selectedDay,
          isLoading: false,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: 'Failed to load animals: $e',
          clearSuccessMessage: true,
        ),
      );
    }
  }

  Future<void> _onAddAnimal(
    AddAnimalEvent event,
    Emitter<HomeState> emit,
  ) async {
    try {
      emit(state.copyWith(isLoading: true, errorMessage: null, clearSuccessMessage: true));
      await animalRepository.insertAnimal(event.animal);
      final animals = await animalRepository.fetchAnimals(
        selectedDay: state.selectedDay,
      );
      emit(
        state.copyWith(
          animals: animals,
          isLoading: false,
          successMessage: 'Animal added successfully',
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: 'Failed to save animal: $e',
          clearSuccessMessage: true,
        ),
      );
    }
  }

  Future<void> _onUpdateAnimal(
    UpdateAnimalEvent event,
    Emitter<HomeState> emit,
  ) async {
    try {
      emit(state.copyWith(isLoading: true, errorMessage: null, clearSuccessMessage: true));
      await animalRepository.updateAnimal(event.animal);
      final animals = await animalRepository.fetchAnimals(
        selectedDay: state.selectedDay,
      );
      emit(
        state.copyWith(
          animals: animals,
          isLoading: false,
          successMessage: 'Animal updated successfully',
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: 'Failed to update animal: $e',
          clearSuccessMessage: true,
        ),
      );
    }
  }
}
