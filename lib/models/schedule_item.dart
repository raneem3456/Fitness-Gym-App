class ScheduleItem {
  final int id;
  final String day;
  final String class_;
  final String time;
  final String icon;
  final String color;

  ScheduleItem({
    required this.id,
    required this.day,
    required this.class_,
    required this.time,
    required this.icon,
    required this.color,
  });

  factory ScheduleItem.fromJson(Map<String, dynamic> json) {
    return ScheduleItem(
      id: json['id'],
      day: json['day'],
      class_: json['class'],
      time: json['time'],
      icon: json['icon'],
      color: json['color'],
    );
  }
}
