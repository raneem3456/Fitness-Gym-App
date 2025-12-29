import 'package:flutter/material.dart';

class ExerciseLibraryPage extends StatefulWidget {
  const ExerciseLibraryPage({super.key});

  @override
  State<ExerciseLibraryPage> createState() => _ExerciseLibraryPageState();
}

class _ExerciseLibraryPageState extends State<ExerciseLibraryPage> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = 'All';
  String _searchQuery = '';

  final List<Exercise> _exercises = [
    Exercise(
      name: 'Bench Press',
      category: 'Chest',
      description: 'A compound exercise targeting the chest, shoulders, and triceps. Lie on a bench and press the barbell upward.',
      muscles: ['Chest', 'Shoulders', 'Triceps'],
      difficulty: 'Intermediate',
      icon: Icons.fitness_center,
      color: Colors.red,
    ),
    Exercise(
      name: 'Squats',
      category: 'Legs',
      description: 'A fundamental lower body exercise targeting quadriceps, glutes, and hamstrings.',
      muscles: ['Quadriceps', 'Glutes', 'Hamstrings'],
      difficulty: 'Beginner',
      icon: Icons.directions_run,
      color: Colors.blue,
    ),
    Exercise(
      name: 'Deadlift',
      category: 'Back',
      description: 'A compound movement that targets the entire posterior chain including back, glutes, and hamstrings.',
      muscles: ['Back', 'Glutes', 'Hamstrings'],
      difficulty: 'Advanced',
      icon: Icons.sports_gymnastics,
      color: Colors.green,
    ),
    Exercise(
      name: 'Pull-ups',
      category: 'Back',
      description: 'An upper body exercise targeting the latissimus dorsi, biceps, and rear deltoids.',
      muscles: ['Lats', 'Biceps', 'Rear Delts'],
      difficulty: 'Intermediate',
      icon: Icons.accessibility_new,
      color: Colors.orange,
    ),
    Exercise(
      name: 'Shoulder Press',
      category: 'Shoulders',
      description: 'An overhead pressing movement targeting the deltoids and triceps.',
      muscles: ['Shoulders', 'Triceps'],
      difficulty: 'Intermediate',
      icon: Icons.arrow_upward,
      color: Colors.purple,
    ),
    Exercise(
      name: 'Bicep Curls',
      category: 'Arms',
      description: 'An isolation exercise targeting the biceps brachii.',
      muscles: ['Biceps'],
      difficulty: 'Beginner',
      icon: Icons.trending_up,
      color: Colors.pink,
    ),
    Exercise(
      name: 'Tricep Dips',
      category: 'Arms',
      description: 'A bodyweight exercise targeting the triceps and anterior deltoids.',
      muscles: ['Triceps', 'Shoulders'],
      difficulty: 'Intermediate',
      icon: Icons.arrow_downward,
      color: Colors.teal,
    ),
    Exercise(
      name: 'Leg Press',
      category: 'Legs',
      description: 'A machine-based exercise targeting the quadriceps, glutes, and hamstrings.',
      muscles: ['Quadriceps', 'Glutes'],
      difficulty: 'Beginner',
      icon: Icons.speed,
      color: Colors.indigo,
    ),
    Exercise(
      name: 'Barbell Rows',
      category: 'Back',
      description: 'A compound pulling exercise targeting the latissimus dorsi, rhomboids, and biceps.',
      muscles: ['Lats', 'Rhomboids', 'Biceps'],
      difficulty: 'Intermediate',
      icon: Icons.swap_horiz,
      color: Colors.brown,
    ),
    Exercise(
      name: 'Lunges',
      category: 'Legs',
      description: 'A unilateral leg exercise targeting quadriceps, glutes, and hamstrings.',
      muscles: ['Quadriceps', 'Glutes', 'Hamstrings'],
      difficulty: 'Beginner',
      icon: Icons.directions_walk,
      color: Colors.cyan,
    ),
    Exercise(
      name: 'Chest Flyes',
      category: 'Chest',
      description: 'An isolation exercise targeting the pectoral muscles.',
      muscles: ['Chest'],
      difficulty: 'Intermediate',
      icon: Icons.open_with,
      color: Colors.deepOrange,
    ),
    Exercise(
      name: 'Plank',
      category: 'Core',
      description: 'An isometric core exercise that strengthens the entire core and improves stability.',
      muscles: ['Core', 'Shoulders'],
      difficulty: 'Beginner',
      icon: Icons.straighten,
      color: Colors.amber,
    ),
  ];

  List<String> get _categories {
    final categories = _exercises.map((e) => e.category).toSet().toList();
    categories.insert(0, 'All');
    return categories;
  }

  List<Exercise> get _filteredExercises {
    var filtered = _exercises;

    if (_selectedCategory != 'All') {
      filtered = filtered.where((e) => e.category == _selectedCategory).toList();
    }

    if (_searchQuery.isNotEmpty) {
      filtered = filtered
          .where((e) =>
              e.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
              e.description.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();
    }

    return filtered;
  }

  Color _getExercisePastelColor(String category) {
    final colors = {
      'Chest': const Color(0xFFFF6B6B),
      'Back': const Color(0xFF90CAF9),
      'Legs': const Color(0xFFC5E1A5),
      'Arms': const Color(0xFFFFB74D),
      'Shoulders': const Color(0xFFE1BEE7),
      'Core': const Color(0xFFF48FB1),
      'Cardio': const Color(0xFF80DEEA),
      'Full Body': const Color(0xFFB2DFDB),
    };
    return colors[category] ?? const Color(0xFF90CAF9);
  }

  @override
  Widget build(BuildContext context) {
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
                      Icon(Icons.library_books, color: Colors.white, size: 32),
                      SizedBox(width: 16),
                      Text(
                        'Exercise Library',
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
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search exercises...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              setState(() {
                                _searchController.clear();
                                _searchQuery = '';
                              });
                            },
                          )
                        : null,
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  onChanged: (value) {
                    setState(() {
                      _searchQuery = value;
                    });
                  },
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 50,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: _categories.length,
                  itemBuilder: (context, index) {
                    final category = _categories[index];
                    final isSelected = category == _selectedCategory;

                    return Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: FilterChip(
                        label: Text(category),
                        selected: isSelected,
                        onSelected: (selected) {
                          setState(() {
                            _selectedCategory = category;
                          });
                        },
                        selectedColor: const Color(0xFF80DEEA),
                        checkmarkColor: Colors.white,
                        labelStyle: TextStyle(
                          color: isSelected ? Colors.white : Colors.grey.shade700,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: _filteredExercises.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.search_off,
                              size: 80,
                              color: Colors.grey.shade400,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'No exercises found',
                              style: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: 18,
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: _filteredExercises.length,
                        itemBuilder: (context, index) {
                          final exercise = _filteredExercises[index];
                          return Card(
                            margin: const EdgeInsets.only(bottom: 16),
                            elevation: 6,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: InkWell(
                              onTap: () => _showExerciseDetails(exercise),
                              borderRadius: BorderRadius.circular(20),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                padding: const EdgeInsets.all(20),
                                child: Row(
                                  children: [
                                    Card(
                                      elevation: 4,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      child: Container(
                                        width: 70,
                                        height: 70,
                                        decoration: BoxDecoration(
                                          color: _getExercisePastelColor(exercise.category),
                                          borderRadius: BorderRadius.circular(15),
                                        ),
                                        child: Icon(
                                          exercise.icon,
                                          color: Colors.white,
                                          size: 32,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            exercise.name,
                                            style: const TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const SizedBox(height: 6),
                                          Row(
                                            children: [
                                              Container(
                                                padding: const EdgeInsets.symmetric(
                                                  horizontal: 8,
                                                  vertical: 4,
                                                ),
                                                decoration: BoxDecoration(
                                                  color: _getExercisePastelColor(exercise.category).withOpacity(0.1),
                                                  borderRadius: BorderRadius.circular(8),
                                                ),
                                                child: Text(
                                                  exercise.category,
                                                  style: TextStyle(
                                                    color: _getExercisePastelColor(exercise.category),
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(width: 8),
                                              Container(
                                                padding: const EdgeInsets.symmetric(
                                                  horizontal: 8,
                                                  vertical: 4,
                                                ),
                                                decoration: BoxDecoration(
                                                  color: _getDifficultyColor(exercise.difficulty)
                                                      .withOpacity(0.1),
                                                  borderRadius: BorderRadius.circular(8),
                                                ),
                                                child: Text(
                                                  exercise.difficulty,
                                                  style: TextStyle(
                                                    color: _getDifficultyColor(exercise.difficulty),
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    Icon(
                                      Icons.arrow_forward_ios,
                                      size: 16,
                                      color: Colors.grey.shade400,
                                    ),
                                  ],
                                ),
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

  Color _getDifficultyColor(String difficulty) {
    switch (difficulty) {
      case 'Beginner':
        return Colors.green;
      case 'Intermediate':
        return Colors.orange;
      case 'Advanced':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  void _showExerciseDetails(Exercise exercise) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.7,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        expand: false,
        builder: (context, scrollController) => SingleChildScrollView(
          controller: scrollController,
          child: Container(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 50,
                    height: 5,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: _getExercisePastelColor(exercise.category),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Icon(
                        exercise.icon,
                        color: Colors.white,
                        size: 40,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            exercise.name,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: _getExercisePastelColor(exercise.category).withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  exercise.category,
                                  style: TextStyle(
                                    color: _getExercisePastelColor(exercise.category),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: _getDifficultyColor(exercise.difficulty)
                                      .withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  exercise.difficulty,
                                  style: TextStyle(
                                    color: _getDifficultyColor(exercise.difficulty),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                const Text(
                  'Description',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  exercise.description,
                  style: TextStyle(
                    color: Colors.grey.shade700,
                    fontSize: 16,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'Target Muscles',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: exercise.muscles.map((muscle) {
                    return Chip(
                      label: Text(muscle),
                      backgroundColor: exercise.color.withOpacity(0.1),
                      labelStyle: TextStyle(
                        color: exercise.color,
                        fontWeight: FontWeight.w500,
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class Exercise {
  final String name;
  final String category;
  final String description;
  final List<String> muscles;
  final String difficulty;
  final IconData icon;
  final MaterialColor color;

  Exercise({
    required this.name,
    required this.category,
    required this.description,
    required this.muscles,
    required this.difficulty,
    required this.icon,
    required this.color,
  });
}

