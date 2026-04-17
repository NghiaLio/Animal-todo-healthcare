import 'package:sqflite/sqflite.dart';
import 'package:mv_2634/core/database/createTable.dart';
import 'package:mv_2634/models/animalsModels.dart';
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
  Future<List<Animal>> fetchAnimals() async {
    final db = await databaseHelper.database;
    final maps = await db.query(tableAnimals);
    return maps.map((map) => _animalFromMap(map)).toList();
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
    };
  }

  Animal _animalFromMap(Map<String, Object?> map) {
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
    );
  }

  AnimalType _animalTypeFromString(String value) {
    return AnimalType.values.firstWhere(
      (type) => type.name == value,
      orElse: () => AnimalType.cat,
    );
  }
}
