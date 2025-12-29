import 'package:flutter/material.dart';

class AchievementsPage extends StatelessWidget {
  const AchievementsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final achievements = [
      Achievement(
        title: 'First Steps',
        description: 'Complete your first workout',
        icon: Icons.directions_walk,
        color: Colors.blue,
        unlocked: true,
        progress: 100,
        target: 1,
      ),
      Achievement(
        title: 'Week Warrior',
        description: 'Complete 7 workouts in a week',
        icon: Icons.calendar_view_week,
        color: Colors.green,
        unlocked: true,
        progress: 7,
        target: 7,
      ),
      Achievement(
        title: 'Month Master',
        description: 'Complete 20 workouts in a month',
        icon: Icons.calendar_month,
        color: Colors.purple,
        unlocked: false,
        progress: 18,
        target: 20,
      ),
      Achievement(
        title: 'Century Club',
        description: 'Complete 100 workouts',
        icon: Icons.emoji_events,
        color: Colors.amber,
        unlocked: false,
        progress: 45,
        target: 100,
      ),
      Achievement(
        title: 'Early Bird',
        description: 'Complete 10 morning workouts',
        icon: Icons.wb_sunny,
        color: Colors.orange,
        unlocked: false,
        progress: 6,
        target: 10,
      ),
      Achievement(
        title: 'Strength Builder',
        description: 'Increase your bench press by 20kg',
        icon: Icons.trending_up,
        color: Colors.red,
        unlocked: false,
        progress: 12,
        target: 20,
      ),
      Achievement(
        title: 'Marathon Runner',
        description: 'Complete 10 workouts over 90 minutes',
        icon: Icons.timer,
        color: Colors.teal,
        unlocked: false,
        progress: 3,
        target: 10,
      ),
      Achievement(
        title: 'Perfect Week',
        description: 'Work out every day for a week',
        icon: Icons.star,
        color: Colors.pink,
        unlocked: false,
        progress: 5,
        target: 7,
      ),
      Achievement(
        title: 'Social Butterfly',
        description: 'Book 10 group classes',
        icon: Icons.people,
        color: Colors.indigo,
        unlocked: false,
        progress: 7,
        target: 10,
      ),
      Achievement(
        title: 'Nutrition Master',
        description: 'Log meals for 30 days',
        icon: Icons.restaurant,
        color: Colors.brown,
        unlocked: false,
        progress: 15,
        target: 30,
      ),
    ];

    final unlockedCount = achievements.where((a) => a.unlocked).length;
    final totalCount = achievements.length;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFFAFAFA), // Clean white background
        ),
        child: SafeArea(
          child: Column(
            children: [
              Card(
                margin: const EdgeInsets.all(16),
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.emoji_events, color: Colors.white, size: 32),
                      SizedBox(width: 16),
                      Text(
                        'Achievements',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Card(
                  elevation: 6,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.amber.shade400,
                                Colors.orange.shade700,
                              ],
                            ),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: const Icon(
                            Icons.emoji_events,
                            color: Colors.white,
                            size: 32,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Progress',
                                style: TextStyle(
                                  color: Colors.grey.shade600,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '$unlockedCount / $totalCount Achievements',
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          '${(unlockedCount / totalCount * 100).toInt()}%',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF212121),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: achievements.length,
                  itemBuilder: (context, index) {
                    final achievement = achievements[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 16),
                      elevation: achievement.unlocked ? 8 : 4,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          color: achievement.unlocked
                              ? Colors.white
                              : Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(20),
                          border: achievement.unlocked
                              ? Border.all(
                                  color: _getAchievementPastelColor(achievement.color).withOpacity(0.3),
                                  width: 2,
                                )
                              : null,
                        ),
                        padding: const EdgeInsets.all(20),
                        child: Row(
                          children: [
                            Stack(
                              children: [
                                Container(
                                  width: 80,
                                  height: 80,
                                  decoration: BoxDecoration(
                                    color: achievement.unlocked
                                        ? _getAchievementPastelColor(achievement.color)
                                        : Colors.grey.shade300,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Icon(
                                    achievement.icon,
                                    color: achievement.unlocked
                                        ? Colors.white
                                        : Colors.grey.shade500,
                                    size: 40,
                                  ),
                                ),
                                if (achievement.unlocked)
                                  Positioned(
                                    top: -5,
                                    right: -5,
                                    child: Container(
                                      padding: const EdgeInsets.all(4),
                                      decoration: const BoxDecoration(
                                        color: Colors.green,
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(
                                        Icons.check,
                                        color: Colors.white,
                                        size: 16,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          achievement.title,
                                          style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                            color: achievement.unlocked
                                                ? Colors.black
                                                : Colors.grey.shade600,
                                          ),
                                        ),
                                      ),
                                      if (achievement.unlocked)
                                        Icon(
                                          Icons.verified,
                                          color: achievement.color,
                                          size: 20,
                                        ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    achievement.description,
                                    style: TextStyle(
                                      color: Colors.grey.shade600,
                                      fontSize: 14,
                                    ),
                                  ),
                                  if (!achievement.unlocked) ...[
                                    const SizedBox(height: 12),
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(10),
                                      child: LinearProgressIndicator(
                                        value: achievement.progress /
                                            achievement.target,
                                        minHeight: 8,
                                        backgroundColor:
                                            achievement.color.withOpacity(0.1),
                                        valueColor: AlwaysStoppedAnimation<Color>(
                                            achievement.color),
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '${achievement.progress} / ${achievement.target}',
                                      style: TextStyle(
                                        color: Colors.grey.shade600,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Color _getAchievementPastelColor(MaterialColor color) {
    final colorMap = {
      Colors.blue: const Color(0xFF90CAF9),
      Colors.green: const Color(0xFFC5E1A5),
      Colors.purple: const Color(0xFFE1BEE7),
      Colors.orange: const Color(0xFFFFB74D),
      Colors.red: const Color(0xFFFF6B6B),
      Colors.teal: const Color(0xFF80DEEA),
      Colors.pink: const Color(0xFFF48FB1),
      Colors.indigo: const Color(0xFFB2DFDB),
    };
    return colorMap[color] ?? const Color(0xFF90CAF9);
  }
}

class Achievement {
  final String title;
  final String description;
  final IconData icon;
  final MaterialColor color;
  final bool unlocked;
  final int progress;
  final int target;

  Achievement({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.unlocked,
    required this.progress,
    required this.target,
  });
}

