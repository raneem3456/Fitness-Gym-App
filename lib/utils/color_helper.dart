import 'package:flutter/material.dart';

class ColorHelper {
  static MaterialColor getColorFromString(String colorName) {
    switch (colorName.toLowerCase()) {
      case 'blue':
        return Colors.blue;
      case 'purple':
        return Colors.purple;
      case 'red':
        return Colors.red;
      case 'orange':
        return Colors.orange;
      case 'green':
        return Colors.green;
      case 'teal':
        return Colors.teal;
      case 'cyan':
        return Colors.cyan;
      default:
        return Colors.blue;
    }
  }

  static IconData getIconFromString(String iconName) {
    switch (iconName) {
      case 'fitness_center':
        return Icons.fitness_center;
      case 'self_improvement':
        return Icons.self_improvement;
      case 'speed':
        return Icons.speed;
      case 'sports_gymnastics':
        return Icons.sports_gymnastics;
      case 'directions_run':
        return Icons.directions_run;
      case 'accessibility_new':
        return Icons.accessibility_new;
      case 'water_drop':
        return Icons.water_drop;
      case 'restaurant_menu':
        return Icons.restaurant_menu;
      case 'local_dining':
        return Icons.local_dining;
      case 'egg':
        return Icons.egg;
      case 'eco':
        return Icons.eco;
      default:
        return Icons.fitness_center;
    }
  }
}

