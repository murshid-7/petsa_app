class Pet {
  final String id;
  final String name;
  final String breed;
  final String type;
  final String imageUrl;
  final DateTime dateOfBirth;
  final double weight;
  final String weightUnit;
  final String activityLevel;

  Pet({
    required this.id,
    required this.name,
    required this.breed,
    required this.type,
    required this.imageUrl,
    required this.dateOfBirth,
    required this.weight,
    required this.weightUnit,
    required this.activityLevel,
  });

  int get age {
    final now = DateTime.now();
    int age = now.year - dateOfBirth.year;
    if (now.month < dateOfBirth.month ||
        (now.month == dateOfBirth.month && now.day < dateOfBirth.day)) {
      age--;
    }
    return age;
  }
}

// Sample data
final samplePet = Pet(
  id: '1',
  name: 'Puffy D Luffy',
  breed: 'German Shepherd',
  type: 'Dog',
  imageUrl: 'https://images.unsplash.com/photo-1574158622682-e40e69881006?w=400&h=400&fit=crop',
  dateOfBirth: DateTime(2021, 9, 2),
  weight: 24,
  weightUnit: 'Kg',
  activityLevel: 'Moderate Activity',
);
