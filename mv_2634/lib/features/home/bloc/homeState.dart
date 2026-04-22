import 'package:equatable/equatable.dart';
import '../models/animalsModels.dart';

class HomeState extends Equatable {
  final List<Animal> animals;
  final DateTime selectedDay;
  final bool isLoading;
  final String? errorMessage;
  final String? successMessage;
  final bool deletedState;
  const HomeState({
    required this.animals,
    required this.selectedDay,
    this.isLoading = false,
    this.errorMessage,
    this.successMessage,
    this.deletedState = false,
  });

  @override
  List<Object?> get props => [
    animals,
    selectedDay,
    isLoading,
    errorMessage,
    successMessage,
    deletedState,
  ];

  HomeState copyWith({
    List<Animal>? animals,
    DateTime? selectedDay,
    bool? isLoading,
    String? errorMessage,
    String? successMessage,
    bool? deletedState,
    bool clearSuccessMessage = false,
    bool clearErrorMessage = false,
  }) {
    return HomeState(
      animals: animals ?? this.animals,
      selectedDay: selectedDay ?? this.selectedDay,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearErrorMessage ? null : (errorMessage ?? this.errorMessage),
      successMessage: clearSuccessMessage ? null : (successMessage ?? this.successMessage),
      deletedState: deletedState ?? this.deletedState,
    );
  }
}
