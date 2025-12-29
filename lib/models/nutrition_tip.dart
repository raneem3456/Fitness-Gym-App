class NutritionTip {
  final int id;
  final String title;
  final String desc;
  final String icon;
  final String color;
  final String time;

  NutritionTip({
    required this.id,
    required this.title,
    required this.desc,
    required this.icon,
    required this.color,
    required this.time,
  });

  factory NutritionTip.fromJson(Map<String, dynamic> json) {
    return NutritionTip(
      id: json['id'],
      title: json['title'],
      desc: json['desc'],
      icon: json['icon'],
      color: json['color'],
      time: json['time'],
    );
  }
}

