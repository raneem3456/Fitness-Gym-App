import 'package:flutter/material.dart';
import '../services/api_service.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final cards = [
      _HomeCardData(
        title: 'Workouts',
        icon: Icons.fitness_center,
        route: '/workouts',
        color: const Color(0xFFFFE082), // Yellow pastel
        gradient: [const Color(0xFFFFE082), const Color(0xFFFFD54F)],
      ),
      _HomeCardData(
        title: 'Schedule',
        icon: Icons.calendar_today,
        route: '/schedule',
        color: const Color(0xFFE1BEE7), // Purple pastel
        gradient: [const Color(0xFFE1BEE7), const Color(0xFFCE93D8)],
      ),
      _HomeCardData(
        title: 'Progress',
        icon: Icons.trending_up,
        route: '/progress',
        color: const Color(0xFFB2DFDB), // Teal pastel
        gradient: [const Color(0xFFB2DFDB), const Color(0xFF80CBC4)],
      ),
      _HomeCardData(
        title: 'Profile',
        icon: Icons.person,
        route: '/profile',
        color: const Color(0xFFC5E1A5), // Green pastel
        gradient: [const Color(0xFFC5E1A5), const Color(0xFFAED581)],
      ),
      _HomeCardData(
        title: 'Classes',
        icon: Icons.list_alt,
        route: '/classes',
        color: const Color(0xFF90CAF9), // Blue pastel
        gradient: [const Color(0xFF90CAF9), const Color(0xFF64B5F6)],
      ),
      _HomeCardData(
        title: 'Trainers',
        icon: Icons.people_alt,
        route: '/trainers',
        color: const Color(0xFFFFB74D), // Orange pastel
        gradient: [const Color(0xFFFFB74D), const Color(0xFFFFA726)],
      ),
      _HomeCardData(
        title: 'Nutrition',
        icon: Icons.restaurant,
        route: '/nutrition',
        color: const Color(0xFFF48FB1), // Pink pastel
        gradient: [const Color(0xFFF48FB1), const Color(0xFFF06292)],
      ),
      _HomeCardData(
        title: 'Timer',
        icon: Icons.timer,
        route: '/timer',
        color: const Color(0xFFFFAB91), // Coral pastel
        gradient: [const Color(0xFFFFAB91), const Color(0xFFFF8A65)],
      ),
      _HomeCardData(
        title: 'Workout Log',
        icon: Icons.assignment,
        route: '/workout-log',
        color: const Color(0xFFFFCC80), // Amber pastel
        gradient: [const Color(0xFFFFCC80), const Color(0xFFFFB74D)],
      ),
      _HomeCardData(
        title: 'Statistics',
        icon: Icons.analytics,
        route: '/statistics',
        color: const Color(0xFFA5D6A7), // Light green pastel
        gradient: [const Color(0xFFA5D6A7), const Color(0xFF81C784)],
      ),
      _HomeCardData(
        title: 'Exercise Library',
        icon: Icons.library_books,
        route: '/exercise-library',
        color: const Color(0xFF80DEEA), // Cyan pastel
        gradient: [const Color(0xFF80DEEA), const Color(0xFF4DD0E1)],
      ),
      _HomeCardData(
        title: 'Achievements',
        icon: Icons.emoji_events,
        route: '/achievements',
        color: const Color(0xFFFFD54F), // Yellow pastel
        gradient: [const Color(0xFFFFD54F), const Color(0xFFFFCA28)],
      ),
    ];

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          color: Color(0xFFFAFAFA), // Clean white background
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
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Hello, Athlete 👋',
                            style: TextStyle(
                              color: Color(0xFF212121),
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Choose what you want to track today',
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                      IconButton(
                        icon: Icon(Icons.logout, color: Colors.grey.shade700),
                        onPressed: () async {
                          await ApiService.clearToken();
                          if (context.mounted) {
                            Navigator.pushReplacementNamed(context, '/login');
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: GridView.builder(
                    itemCount: cards.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisExtent: 200,
                          mainAxisSpacing: 16,
                          crossAxisSpacing: 16,
                        ),
                    itemBuilder: (context, index) {
                      final card = cards[index];
                      return Card(
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            color: card.color,
                            borderRadius: BorderRadius.circular(25),
                            boxShadow: [
                              BoxShadow(
                                color: card.color.withOpacity(0.4),
                                blurRadius: 20,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: () {
                                Navigator.pushNamed(context, card.route);
                              },
                              borderRadius: BorderRadius.circular(25),
                              child: Stack(
                                children: [
                                  // Background pattern
                                  Positioned.fill(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(25),
                                        gradient: LinearGradient(
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                          colors: [
                                            card.color,
                                            card.color.withOpacity(0.7),
                                          ],
                                        ),
                                      ),
                                      child: Icon(
                                        card.icon,
                                        size: 100,
                                        color: Colors.white.withOpacity(0.15),
                                      ),
                                    ),
                                  ),
                                  // Content
                                  Padding(
                                    padding: const EdgeInsets.all(20),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.all(12),
                                          decoration: BoxDecoration(
                                            color: Colors.white.withOpacity(
                                              0.3,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              15,
                                            ),
                                          ),
                                          child: Icon(
                                            card.icon,
                                            size: 32,
                                            color: Colors.white,
                                          ),
                                        ),
                                        const Spacer(),
                                        Text(
                                          card.title,
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                            shadows: [
                                              Shadow(
                                                color: Colors.black26,
                                                blurRadius: 4,
                                                offset: Offset(0, 2),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HomeCardData {
  final String title;
  final IconData icon;
  final String route;
  final Color color;
  final List<Color> gradient;

  _HomeCardData({
    required this.title,
    required this.icon,
    required this.route,
    required this.color,
    required this.gradient,
  });
}
