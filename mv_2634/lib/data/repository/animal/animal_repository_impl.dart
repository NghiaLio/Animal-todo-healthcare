import 'package:sqflite/sqflite.dart';
import 'package:mv_2634/core/database/createTable.dart';
import 'package:mv_2634/models/animalsModels.dart';
import '../../../models/animalsTodoTask.dart';
import 'animal_repository.dart';

class AnimalRepositoryImpl implements AnimalRepository {
  final DatabaseHelper databaseHelper;

  AnimalRepositoryImpl({required this.databaseHelper});

  @override
  Future<int> insertAnimal(Animal animal) async {
    final db = await databaseHelper.database;
    return await db.insert(
      tableAnimals,
      _animalToMap(animal),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<List<Animal>> fetchAnimals({DateTime? selectedDay}) async {
    final db = await databaseHelper.database;
    final normalizedDay = _normalizeDay(selectedDay ?? DateTime.now());
    final nextDay = normalizedDay.add(const Duration(days: 1));

    final maps = await db.query(
      tableAnimals,
      where: '$columnCreatedAt >= ? AND $columnCreatedAt < ?',
      whereArgs: [normalizedDay.toIso8601String(), nextDay.toIso8601String()],
      orderBy: '$columnCreatedAt DESC',
    );

    return Future.wait(maps.map(_animalFromMap));
  }

  @override
  Future<Animal?> fetchAnimalById(int id) async {
    final db = await databaseHelper.database;
    final maps = await db.query(
      tableAnimals,
      where: '$columnAnimalId = ?',
      whereArgs: [id],
    );

    if (maps.isEmpty) {
      return null;
    }

    return _animalFromMap(maps.first);
  }

  @override
  Future<int> updateAnimal(Animal animal) async {
    final db = await databaseHelper.database;
    return await db.update(
      tableAnimals,
      _animalToMap(animal),
      where: '$columnAnimalId = ?',
      whereArgs: [animal.id],
    );
  }

  @override
  Future<int> deleteAnimal(int id) async {
    final db = await databaseHelper.database;
    return await db.delete(
      tableAnimals,
      where: '$columnAnimalId = ?',
      whereArgs: [id],
    );
  }

  @override
  Future<int> deleteAllAnimals() async {
    final db = await databaseHelper.database;
    return await db.delete(tableAnimals);
  }

  Map<String, Object?> _animalToMap(Animal animal) {
    return {
      columnAnimalId: animal.id == 0 ? null : animal.id,
      columnName: animal.name,
      columnSex: animal.sex,
      columnImageUrl: animal.imageUrl,
      columnType: animal.type.name,
      columnBreed: animal.breed,
      columnDateOfBirth: animal.dateOfBirth.toIso8601String(),
      columnWeight: animal.weight,
      columnAllergies: animal.allergies,
      columnCreatedAt: animal.createdAt.toIso8601String(),
    };
  }

  Future<Animal> _animalFromMap(Map<String, Object?> map) async {
    final db = await databaseHelper.database;
    final animalId = map[columnAnimalId] as int;
    final todoMaps = await db.query(
      tableAnimalTodoTasks,
      where: '$columnAnimalForeignKey = ?',
      whereArgs: [animalId],
      orderBy: '$columnTaskId DESC',
      limit: 3,
    );

    return Animal(
      id: map[columnAnimalId] as int,
      name: map[columnName] as String,
      sex: map[columnSex] as String,
      imageUrl: map[columnImageUrl] as String,
      type: _animalTypeFromString(map[columnType] as String),
      breed: map[columnBreed] as String,
      dateOfBirth: DateTime.parse(map[columnDateOfBirth] as String),
      weight: map[columnWeight] as double,
      allergies: map[columnAllergies] as String,
      todoTasks: todoMaps
          .map(
            (todoMap) => AnimalsTodoTask(
              taskId: todoMap[columnTaskId] as int?,
              title: todoMap[columnTitle] as String,
              dueDate: DateTime.parse(todoMap[columnDueDate] as String),
              isCompleted: (todoMap[columnIsCompleted] as int) == 1,
            ),
          )
          .toList(),
      createdAt: _parseDateTime(map[columnCreatedAt] as String?),
    );
  }

  DateTime _normalizeDay(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  DateTime _parseDateTime(String? rawValue) {
    if (rawValue == null || rawValue.isEmpty) {
      return DateTime.now();
    }

    final parsed = DateTime.tryParse(rawValue);
    if (parsed != null) {
      return parsed;
    }

    final sqliteFormatParsed = DateTime.tryParse(
      rawValue.replaceFirst(' ', 'T'),
    );
    return sqliteFormatParsed ?? DateTime.now();
  }

  AnimalType _animalTypeFromString(String value) {
    return AnimalType.values.firstWhere(
      (type) => type.name == value,
      orElse: () => AnimalType.cat,
    );
  }
}
