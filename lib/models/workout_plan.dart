class WorkoutPlan {
  final int id;
  final String name;
  final String duration;
  final String level;
  final String exercises;
  final String color;
  final String icon;

  WorkoutPlan({
    required this.id,
    required this.name,
    required this.duration,
    required this.level,
    required this.exercises,
    required this.color,
    required this.icon,
  });

  factory WorkoutPlan.fromJson(Map<String, dynamic> json) {
    return WorkoutPlan(
      id: json['id'],
      name: json['name'],
      duration: json['duration'],
      level: json['level'],
      exercises: json['exercises'],
      color: json['color'],
      icon: json['icon'],
    );
  }
}

