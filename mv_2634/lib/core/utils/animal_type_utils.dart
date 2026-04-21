import '../../features/home/models/animalsModels.dart';

const List<String> animalTypeLabels = [
  'Cat',
  'Dog',
  'Rabbit',
  'Hamster',
  'Bird',
  'Fish',
  'Turtle',
  'Lizard',
  'Snake',
  'Frog',
];

String animalTypeLabel(AnimalType type) {
  switch (type) {
    case AnimalType.cat:
      return 'Cat';
    case AnimalType.dog:
      return 'Dog';
    case AnimalType.rabbit:
      return 'Rabbit';
    case AnimalType.hamster:
      return 'Hamster';
    case AnimalType.bird:
      return 'Bird';
    case AnimalType.fish:
      return 'Fish';
    case AnimalType.turtle:
      return 'Turtle';
    case AnimalType.lizard:
      return 'Lizard';
    case AnimalType.snake:
      return 'Snake';
    case AnimalType.frog:
      return 'Frog';
  }
}

AnimalType animalTypeFromLabel(String label) {
  switch (label) {
    case 'Cat':
      return AnimalType.cat;
    case 'Dog':
      return AnimalType.dog;
    case 'Rabbit':
      return AnimalType.rabbit;
    case 'Hamster':
      return AnimalType.hamster;
    case 'Bird':
      return AnimalType.bird;
    case 'Fish':
      return AnimalType.fish;
    case 'Turtle':
      return AnimalType.turtle;
    case 'Lizard':
      return AnimalType.lizard;
    case 'Snake':
      return AnimalType.snake;
    case 'Frog':
      return AnimalType.frog;
    default:
      return AnimalType.cat;
  }
}
