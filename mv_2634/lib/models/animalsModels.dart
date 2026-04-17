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
    String? allergies,}
  ){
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
    );
  }
}