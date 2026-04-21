import '../../todo/models/animalsTodoTask.dart';

enum AnimalType {
  cat,
  dog,
  rabbit,
  hamster,
  bird,
  fish,
  turtle,
  lizard,
  snake,
  frog,
}

class Animal {
  final int id;
  final String name;
  final String sex;
  final String imageUrl;
  final AnimalType type;
  final String breed;
  final DateTime dateOfBirth;
  final double weight;
  final String allergies;
  final List<AnimalsTodoTask> todoTasks;
  final DateTime createdAt;

  Animal({
    required this.id,
    required this.name,
    required this.sex,
    required this.imageUrl,
    required this.type,
    required this.breed,
    required this.dateOfBirth,
    required this.weight,
    required this.allergies,
    this.todoTasks = const [],
    required this.createdAt,
  });

  Animal copyWith({
    int? id,
    String? name,
    String? sex,
    String? imageUrl,
    AnimalType? type,
    String? breed,
    DateTime? dateOfBirth,
    double? weight,
    String? allergies,
    List<AnimalsTodoTask>? todoTasks,
    DateTime? createdAt,
  }) {
    return Animal(
      id: id ?? this.id,
      name: name ?? this.name,
      sex: sex ?? this.sex,
      imageUrl: imageUrl ?? this.imageUrl,
      type: type ?? this.type,
      breed: breed ?? this.breed,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      weight: weight ?? this.weight,
      allergies: allergies ?? this.allergies,
      todoTasks: todoTasks ?? this.todoTasks,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  factory Animal.fromMap(Map<String, dynamic> map) {
    final rawTodoTasks = map['todoTasks'];
    final rawCreatedAt = map['createdAt'] as String?;

    return Animal(
      id: map['id'] as int,
      name: map['name'] as String,
      sex: map['sex'] as String,
      imageUrl: map['imageUrl'] as String,
      type: AnimalType.values.firstWhere((e) => e.name == map['type']),
      breed: map['breed'] as String,
      dateOfBirth: DateTime.parse(map['dateOfBirth']),
      weight: (map['weight'] as num).toDouble(),
      allergies: map['allergies'] as String,
      todoTasks: rawTodoTasks is List<dynamic>
          ? rawTodoTasks
                .map((e) => AnimalsTodoTask.fromMap(e as Map<String, dynamic>))
                .toList()
          : const [],
      createdAt: rawCreatedAt != null
          ? DateTime.parse(rawCreatedAt)
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'sex': sex,
      'imageUrl': imageUrl,
      'type': type.name,
      'breed': breed,
      'dateOfBirth': dateOfBirth.toIso8601String(),
      'weight': weight,
      'allergies': allergies,
      'todoTasks': todoTasks.map((e) => e.toMap()).toList(),
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
