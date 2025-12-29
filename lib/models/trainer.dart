class Trainer {
  final int id;
  final String name;
  final String specialty;
  final String experience;
  final String rating;
  final String color;

  Trainer({
    required this.id,
    required this.name,
    required this.specialty,
    required this.experience,
    required this.rating,
    required this.color,
  });

  factory Trainer.fromJson(Map<String, dynamic> json) {
    return Trainer(
      id: json['id'],
      name: json['name'],
      specialty: json['specialty'],
      experience: json['experience'],
      rating: json['rating'],
      color: json['color'],
    );
  }
}
