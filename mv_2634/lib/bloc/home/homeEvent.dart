import 'package:equatable/equatable.dart';
import 'package:mv_2634/models/animalsModels.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object?> get props => [];
}

class LoadAnimalsEvent extends HomeEvent {
  final DateTime selectedDay;

  const LoadAnimalsEvent({required this.selectedDay});

  @override
  List<Object?> get props => [selectedDay];
}

class UpdateAnimalEvent extends HomeEvent {
  final Animal animal;

  const UpdateAnimalEvent({required this.animal});

  @override
  List<Object?> get props => [animal];
}

class AddAnimalEvent extends HomeEvent {
  final Animal animal;

  const AddAnimalEvent({required this.animal});

  @override
  List<Object?> get props => [animal];
}

class DeleteAnimalEvent extends HomeEvent {
  final int animalId;

  const DeleteAnimalEvent(this.animalId);

  @override
  List<Object?> get props => [animalId];
}
