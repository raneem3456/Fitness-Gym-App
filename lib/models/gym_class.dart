class GymClass {
  final int id;
  final String name;
  final String time;
  final String level;
  final String duration;
  final String icon;
  final String color;

  GymClass({
    required this.id,
    required this.name,
    required this.time,
    required this.level,
    required this.duration,
    required this.icon,
    required this.color,
  });

  factory GymClass.fromJson(Map<String, dynamic> json) {
    return GymClass(
      id: json['id'],
      name: json['name'],
      time: json['time'],
      level: json['level'],
      duration: json['duration'],
      icon: json['icon'],
      color: json['color'],
    );
  }
}
