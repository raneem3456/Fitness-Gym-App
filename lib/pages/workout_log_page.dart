import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class WorkoutLogPage extends StatefulWidget {
  const WorkoutLogPage({super.key});

  @override
  State<WorkoutLogPage> createState() => _WorkoutLogPageState();
}

class _WorkoutLogPageState extends State<WorkoutLogPage> {
  final List<WorkoutLogEntry> _workoutLogs = [
    WorkoutLogEntry(
      date: DateTime.now().subtract(const Duration(days: 2)),
      workoutName: 'Chest & Triceps',
      duration: 75,
      exercises: [
        ExerciseLog(name: 'Bench Press', sets: 4, reps: '8-10', weight: '80kg'),
        ExerciseLog(name: 'Incline Dumbbell Press', sets: 3, reps: '10-12', weight: '30kg'),
        ExerciseLog(name: 'Tricep Dips', sets: 3, reps: '12-15', weight: 'Bodyweight'),
      ],
    ),
    WorkoutLogEntry(
      date: DateTime.now().subtract(const Duration(days: 1)),
      workoutName: 'Back & Biceps',
      duration: 70,
      exercises: [
        ExerciseLog(name: 'Deadlift', sets: 4, reps: '6-8', weight: '120kg'),
        ExerciseLog(name: 'Pull-ups', sets: 3, reps: '10-12', weight: 'Bodyweight'),
        ExerciseLog(name: 'Barbell Rows', sets: 3, reps: '8-10', weight: '70kg'),
      ],
    ),
    WorkoutLogEntry(
      date: DateTime.now(),
      workoutName: 'Legs & Shoulders',
      duration: 80,
      exercises: [
        ExerciseLog(name: 'Squats', sets: 4, reps: '8-10', weight: '100kg'),
        ExerciseLog(name: 'Leg Press', sets: 3, reps: '12-15', weight: '150kg'),
        ExerciseLog(name: 'Shoulder Press', sets: 3, reps: '10-12', weight: '40kg'),
      ],
    ),
  ];

  void _showAddWorkoutDialog() {
    final workoutNameController = TextEditingController();
    final durationController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text(
          'Add Workout',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: workoutNameController,
              decoration: const InputDecoration(
                labelText: 'Workout Name',
                prefixIcon: Icon(Icons.fitness_center),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: durationController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Duration (minutes)',
                prefixIcon: Icon(Icons.timer),
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (workoutNameController.text.isNotEmpty) {
                setState(() {
                  _workoutLogs.insert(
                    0,
                    WorkoutLogEntry(
                      date: DateTime.now(),
                      workoutName: workoutNameController.text,
                      duration: int.tryParse(durationController.text) ?? 0,
                      exercises: [],
                    ),
                  );
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Workout added successfully!'),
                    backgroundColor: Colors.green,
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('Add', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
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
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.assignment, color: Colors.white, size: 32),
                          SizedBox(width: 16),
                          Text(
                            'Workout Log',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      IconButton(
                        icon: const Icon(Icons.add_circle, color: Colors.white),
                        onPressed: _showAddWorkoutDialog,
                        tooltip: 'Add Workout',
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: _workoutLogs.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.fitness_center,
                              size: 80,
                              color: Colors.grey.shade400,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'No workouts logged yet',
                              style: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: 18,
                              ),
                            ),
                            const SizedBox(height: 8),
                            ElevatedButton.icon(
                              onPressed: _showAddWorkoutDialog,
                              icon: const Icon(Icons.add),
                              label: const Text('Add First Workout'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.amber,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                  vertical: 12,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: _workoutLogs.length,
                        itemBuilder: (context, index) {
                          final log = _workoutLogs[index];
                          final isToday = log.date.day == DateTime.now().day &&
                              log.date.month == DateTime.now().month &&
                              log.date.year == DateTime.now().year;

                          return Card(
                            margin: const EdgeInsets.only(bottom: 16),
                            elevation: 6,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20),
                                border: isToday
                                    ? Border.all(
                                        color: const Color(0xFFFFB74D),
                                        width: 2,
                                      )
                                    : null,
                              ),
                              padding: const EdgeInsets.all(20),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                Icon(
                                                  Icons.fitness_center,
                                                  color: const Color(0xFF212121),
                                                  size: 24,
                                                ),
                                                const SizedBox(width: 8),
                                                Expanded(
                                                  child: Text(
                                                    log.workoutName,
                                                    style: const TextStyle(
                                                      fontSize: 20,
                                                      fontWeight: FontWeight.bold,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 8),
                                            Row(
                                              children: [
                                                Icon(
                                                  Icons.calendar_today,
                                                  size: 16,
                                                  color: Colors.grey.shade600,
                                                ),
                                                const SizedBox(width: 6),
                                                Text(
                                                  isToday
                                                      ? 'Today'
                                                      : DateFormat('MMM dd, yyyy')
                                                          .format(log.date),
                                                  style: TextStyle(
                                                    color: Colors.grey.shade600,
                                                    fontSize: 14,
                                                  ),
                                                ),
                                                const SizedBox(width: 16),
                                                Icon(
                                                  Icons.timer,
                                                  size: 16,
                                                  color: Colors.grey.shade600,
                                                ),
                                                const SizedBox(width: 6),
                                                Text(
                                                  '${log.duration} min',
                                                  style: TextStyle(
                                                    color: Colors.grey.shade600,
                                                    fontSize: 14,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                      if (isToday)
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 12,
                                            vertical: 6,
                                          ),
                                          decoration: BoxDecoration(
                                            color: const Color(0xFFFFB74D).withOpacity(0.2),
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                          child: const Text(
                                            'Today',
                                            style: TextStyle(
                                              color: Colors.amber,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                  if (log.exercises.isNotEmpty) ...[
                                    const SizedBox(height: 16),
                                    const Divider(),
                                    const SizedBox(height: 12),
                                    Text(
                                      'Exercises',
                                      style: TextStyle(
                                        color: Colors.grey.shade700,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    ...log.exercises.map((exercise) => Padding(
                                          padding: const EdgeInsets.only(bottom: 12),
                                          child: Container(
                                            padding: const EdgeInsets.all(12),
                                            decoration: BoxDecoration(
                                              color: const Color(0xFFFFB74D).withOpacity(0.1),
                                              borderRadius: BorderRadius.circular(12),
                                              border: Border.all(
                                                color: const Color(0xFFFFB74D).withOpacity(0.3),
                                              ),
                                            ),
                                            child: Row(
                                              children: [
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment.start,
                                                    children: [
                                                      Text(
                                                        exercise.name,
                                                        style: const TextStyle(
                                                          fontWeight: FontWeight.bold,
                                                          fontSize: 16,
                                                        ),
                                                      ),
                                                      const SizedBox(height: 4),
                                                      Row(
                                                        children: [
                                                          _ExerciseDetail(
                                                            icon: Icons.repeat,
                                                            label:
                                                                '${exercise.sets} sets',
                                                            color: Colors.blue,
                                                          ),
                                                          const SizedBox(width: 16),
                                                          _ExerciseDetail(
                                                            icon: Icons.numbers,
                                                            label: exercise.reps,
                                                            color: Colors.green,
                                                          ),
                                                          const SizedBox(width: 16),
                                                          _ExerciseDetail(
                                                            icon: Icons.monitor_weight,
                                                            label: exercise.weight,
                                                            color: Colors.red,
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        )),
                                  ],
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
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddWorkoutDialog,
        backgroundColor: Colors.amber,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text(
          'Add Workout',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}

class _ExerciseDetail extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _ExerciseDetail({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 14, color: color),
        const SizedBox(width: 4),
        Text(
          label,
          style: TextStyle(
            color: Colors.grey.shade700,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}

class WorkoutLogEntry {
  final DateTime date;
  final String workoutName;
  final int duration; // in minutes
  final List<ExerciseLog> exercises;

  WorkoutLogEntry({
    required this.date,
    required this.workoutName,
    required this.duration,
    required this.exercises,
  });
}

class ExerciseLog {
  final String name;
  final int sets;
  final String reps;
  final String weight;

  ExerciseLog({
    required this.name,
    required this.sets,
    required this.reps,
    required this.weight,
  });
}

