import 'package:mv_2634/models/animalsModels.dart';

// Mock Data cho Animal
final List<Animal> mockAnimals = [
  Animal(
    id: 1,
    name: 'Whiskers',
    sex: 'Male',
    imageUrl:
        'https://images.unsplash.com/photo-1574158622682-e40e69881006?w=400',
    type: AnimalType.cat,
    breed: 'Persian',
    dateOfBirth: DateTime(2020, 5, 15),
    weight: 4.5,
    allergies: 'None',
  ),
  Animal(
    id: 2,
    name: 'Max',
    sex: 'Male',
    imageUrl:
        'https://images.unsplash.com/photo-1633722715463-d30628519e75?w=400',
    type: AnimalType.dog,
    breed: 'Golden Retriever',
    dateOfBirth: DateTime(2019, 3, 22),
    weight: 32.0,
    allergies: 'Chicken',
  ),
  Animal(
    id: 3,
    name: 'Fluffy',
    sex: 'Female',
    imageUrl:
        'https://images.unsplash.com/photo-1585110396000-c9ffd4d4b3f1?w=400',
    type: AnimalType.rabbit,
    breed: 'Lop-eared',
    dateOfBirth: DateTime(2021, 8, 10),
    weight: 2.3,
    allergies: 'Lettuce',
  ),
  Animal(
    id: 4,
    name: 'Peanut',
    sex: 'Female',
    imageUrl:
        'https://images.unsplash.com/photo-1585314062340-f80a5dd1b51e?w=400',
    type: AnimalType.hamster,
    breed: 'Syrian',
    dateOfBirth: DateTime(2022, 11, 5),
    weight: 0.15,
    allergies: 'None',
  ),
];


final Map<int, List<String>> mockHealthStatus = {
  1: ['Vaccinated', 'Neutered', 'Healthy'],
  2: ['Vaccinated', 'Healthy'],
  3: ['Vaccinated', 'Healthy'],
  4: ['Healthy'],
};