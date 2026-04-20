import 'package:mv_2634/models/animalsModels.dart';

abstract class AnimalRepository {
  Future<int> insertAnimal(Animal animal);
  Future<List<Animal>> fetchAnimals({DateTime? selectedDay});
  Future<Animal?> fetchAnimalById(int id);
  Future<int> updateAnimal(Animal animal);
  Future<int> deleteAnimal(int id);
  Future<int> deleteAllAnimals();
}
