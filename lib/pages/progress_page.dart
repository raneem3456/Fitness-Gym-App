import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ProgressPage extends StatefulWidget {
  const ProgressPage({super.key});

  @override
  State<ProgressPage> createState() => _ProgressPageState();
}

class _ProgressPageState extends State<ProgressPage> {
  final List<ProgressEntry> _progressEntries = [
    ProgressEntry(
      date: DateTime.now().subtract(const Duration(days: 30)),
      weight: 85.5,
      chest: 105,
      waist: 90,
      hips: 100,
      arms: 35,
      thighs: 60,
    ),
    ProgressEntry(
      date: DateTime.now().subtract(const Duration(days: 20)),
      weight: 84.2,
      chest: 106,
      waist: 88,
      hips: 99,
      arms: 36,
      thighs: 61,
    ),
    ProgressEntry(
      date: DateTime.now().subtract(const Duration(days: 10)),
      weight: 83.0,
      chest: 107,
      waist: 86,
      hips: 98,
      arms: 37,
      thighs: 62,
    ),
    ProgressEntry(
      date: DateTime.now(),
      weight: 82.5,
      chest: 108,
      waist: 85,
      hips: 97,
      arms: 38,
      thighs: 63,
    ),
  ];

  void _showAddProgressDialog() {
    final weightController = TextEditingController();
    final chestController = TextEditingController();
    final waistController = TextEditingController();
    final hipsController = TextEditingController();
    final armsController = TextEditingController();
    final thighsController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text(
          'Add Progress Entry',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: weightController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Weight (kg)',
                  prefixIcon: Icon(Icons.monitor_weight),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: chestController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Chest (cm)',
                  prefixIcon: Icon(Icons.accessibility_new),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: waistController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Waist (cm)',
                  prefixIcon: Icon(Icons.straighten),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: hipsController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Hips (cm)',
                  prefixIcon: Icon(Icons.height),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: armsController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Arms (cm)',
                  prefixIcon: Icon(Icons.fitness_center),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: thighsController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Thighs (cm)',
                  prefixIcon: Icon(Icons.directions_run),
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (weightController.text.isNotEmpty) {
                setState(() {
                  _progressEntries.insert(
                    0,
                    ProgressEntry(
                      date: DateTime.now(),
                      weight: double.tryParse(weightController.text) ?? 0,
                      chest: double.tryParse(chestController.text) ?? 0,
                      waist: double.tryParse(waistController.text) ?? 0,
                      hips: double.tryParse(hipsController.text) ?? 0,
                      arms: double.tryParse(armsController.text) ?? 0,
                      thighs: double.tryParse(thighsController.text) ?? 0,
                    ),
                  );
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Progress entry added successfully!'),
                    backgroundColor: Colors.green,
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF90CAF9),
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

  double _getWeightChange() {
    if (_progressEntries.length < 2) return 0;
    return _progressEntries.first.weight - _progressEntries.last.weight;
  }

  @override
  Widget build(BuildContext context) {
    final currentWeight = _progressEntries.isNotEmpty
        ? _progressEntries.first.weight
        : 0.0;
    final weightChange = _getWeightChange();
    final isWeightLoss = weightChange < 0;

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
                      const Row(
                        children: [
                          Icon(Icons.trending_up, color: Color(0xFF212121), size: 32),
                          SizedBox(width: 16),
                          Text(
                            'Progress',
                            style: TextStyle(
                              color: Color(0xFF212121),
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      IconButton(
                        icon: const Icon(Icons.add_circle, color: Color(0xFF212121)),
                        onPressed: _showAddProgressDialog,
                        tooltip: 'Add Progress Entry',
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(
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
                          child: Column(
                            children: [
                              Text(
                                'Current Weight',
                                style: TextStyle(
                                  color: Colors.grey.shade600,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                '${currentWeight.toStringAsFixed(1)} kg',
                                style: const TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xFFB2DFDB),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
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
                          child: Column(
                            children: [
                              Text(
                                'Weight Change',
                                style: TextStyle(
                                  color: Colors.grey.shade600,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    isWeightLoss
                                        ? Icons.trending_down
                                        : Icons.trending_up,
                                    color: isWeightLoss ? Colors.green : Colors.red,
                                    size: 24,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    '${weightChange.abs().toStringAsFixed(1)} kg',
                                    style: TextStyle(
                                      fontSize: 28,
                                      fontWeight: FontWeight.bold,
                                      color: isWeightLoss ? Colors.green : Colors.red,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: _progressEntries.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.track_changes,
                              size: 80,
                              color: Colors.grey.shade400,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'No progress entries yet',
                              style: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: 18,
                              ),
                            ),
                            const SizedBox(height: 8),
                            ElevatedButton.icon(
                              onPressed: _showAddProgressDialog,
                              icon: const Icon(Icons.add),
                              label: const Text('Add First Entry'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFB2DFDB),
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
                        itemCount: _progressEntries.length,
                        itemBuilder: (context, index) {
                          final entry = _progressEntries[index];
                          final isLatest = index == 0;
                          final previousEntry = index < _progressEntries.length - 1
                              ? _progressEntries[index + 1]
                              : null;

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
                                border: isLatest
                                    ? Border.all(
                                        color: const Color(0xFFB2DFDB),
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
                                      Row(
                                        children: [
                                          Icon(
                                            Icons.calendar_today,
                                            color: const Color(0xFF212121),
                                            size: 20,
                                          ),
                                          const SizedBox(width: 8),
                                          Text(
                                            DateFormat('MMM dd, yyyy')
                                                .format(entry.date),
                                            style: const TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                      if (isLatest)
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 12,
                                            vertical: 6,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.indigo.shade100,
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                          child: const Text(
                                            'Latest',
                                            style: TextStyle(
                                              color: const Color(0xFFB2DFDB),
                                              fontWeight: FontWeight.bold,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                  const SizedBox(height: 16),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: _MeasurementCard(
                                          label: 'Weight',
                                          value: '${entry.weight} kg',
                                          icon: Icons.monitor_weight,
                                          color: const Color(0xFFB2DFDB),
                                          change: previousEntry != null
                                              ? entry.weight - previousEntry.weight
                                              : null,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: _MeasurementCard(
                                          label: 'Chest',
                                          value: '${entry.chest} cm',
                                          icon: Icons.accessibility_new,
                                          color: Colors.blue,
                                          change: previousEntry != null
                                              ? entry.chest - previousEntry.chest
                                              : null,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: _MeasurementCard(
                                          label: 'Waist',
                                          value: '${entry.waist} cm',
                                          icon: Icons.straighten,
                                          color: Colors.orange,
                                          change: previousEntry != null
                                              ? entry.waist - previousEntry.waist
                                              : null,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: _MeasurementCard(
                                          label: 'Hips',
                                          value: '${entry.hips} cm',
                                          icon: Icons.height,
                                          color: Colors.purple,
                                          change: previousEntry != null
                                              ? entry.hips - previousEntry.hips
                                              : null,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: _MeasurementCard(
                                          label: 'Arms',
                                          value: '${entry.arms} cm',
                                          icon: Icons.fitness_center,
                                          color: Colors.red,
                                          change: previousEntry != null
                                              ? entry.arms - previousEntry.arms
                                              : null,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: _MeasurementCard(
                                          label: 'Thighs',
                                          value: '${entry.thighs} cm',
                                          icon: Icons.directions_run,
                                          color: Colors.teal,
                                          change: previousEntry != null
                                              ? entry.thighs - previousEntry.thighs
                                              : null,
                                        ),
                                      ),
                                    ],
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
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddProgressDialog,
        backgroundColor: Colors.indigo,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text(
          'Add Entry',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}

class _MeasurementCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;
  final double? change;

  const _MeasurementCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
    this.change,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 18),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  color: Colors.grey.shade700,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          if (change != null && change != 0)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Row(
                children: [
                  Icon(
                    change! > 0 ? Icons.arrow_upward : Icons.arrow_downward,
                    size: 12,
                    color: change! > 0 ? Colors.red : Colors.green,
                  ),
                  const SizedBox(width: 2),
                  Text(
                    change!.abs().toStringAsFixed(1),
                    style: TextStyle(
                      color: change! > 0 ? Colors.red : Colors.green,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class ProgressEntry {
  final DateTime date;
  final double weight;
  final double chest;
  final double waist;
  final double hips;
  final double arms;
  final double thighs;

  ProgressEntry({
    required this.date,
    required this.weight,
    required this.chest,
    required this.waist,
    required this.hips,
    required this.arms,
    required this.thighs,
  });
}

