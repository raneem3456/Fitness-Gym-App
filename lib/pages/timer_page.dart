import 'package:flutter/material.dart';
import 'dart:async';

class TimerPage extends StatefulWidget {
  const TimerPage({super.key});

  @override
  State<TimerPage> createState() => _TimerPageState();
}

class _TimerPageState extends State<TimerPage> {
  Timer? _timer;
  int _totalSeconds = 0;
  bool _isRunning = false;
  int _restSeconds = 60; // Default rest time: 60 seconds
  bool _isRestMode = false;
  Timer? _restTimer;

  @override
  void dispose() {
    _timer?.cancel();
    _restTimer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    if (_isRunning) {
      _pauseTimer();
    } else {
      setState(() {
        _isRunning = true;
      });
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        setState(() {
          _totalSeconds++;
        });
      });
    }
  }

  void _pauseTimer() {
    setState(() {
      _isRunning = false;
    });
    _timer?.cancel();
  }

  void _resetTimer() {
    setState(() {
      _totalSeconds = 0;
      _isRunning = false;
    });
    _timer?.cancel();
  }

  void _startRestTimer() {
    if (_isRestMode) {
      _stopRestTimer();
    } else {
      setState(() {
        _isRestMode = true;
        _restSeconds = 60; // Reset to default
      });
      _restTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
        setState(() {
          if (_restSeconds > 0) {
            _restSeconds--;
          } else {
            _stopRestTimer();
            _showRestCompleteDialog();
          }
        });
      });
    }
  }

  void _stopRestTimer() {
    setState(() {
      _isRestMode = false;
    });
    _restTimer?.cancel();
  }

  void _setRestTime(int seconds) {
    setState(() {
      _restSeconds = seconds;
    });
    _stopRestTimer();
  }

  void _showRestCompleteDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text(
          'Rest Complete! 💪',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: const Text('Time to get back to work!'),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('OK', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  String _formatTime(int seconds) {
    final hours = seconds ~/ 3600;
    final minutes = (seconds % 3600) ~/ 60;
    final secs = seconds % 60;
    
    if (hours > 0) {
      return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
    }
    return '${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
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
                      Icon(Icons.timer, color: Colors.white, size: 32),
                      SizedBox(width: 16),
                      Text(
                        'Workout Timer',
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
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: [
                        // Main Workout Timer
                        Card(
                          elevation: 8,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: Container(
                            padding: const EdgeInsets.all(40),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(25),
                            ),
                            child: Column(
                              children: [
                                Text(
                                  'Workout Time',
                                  style: TextStyle(
                                    color: Colors.grey.shade600,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(height: 20),
                                Text(
                                  _formatTime(_totalSeconds),
                                  style: TextStyle(
                                    fontSize: 64,
                                    fontWeight: FontWeight.bold,
                                    color: const Color(0xFF212121),
                                    letterSpacing: 2,
                                  ),
                                ),
                                const SizedBox(height: 30),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    _TimerButton(
                                      icon: _isRunning
                                          ? Icons.pause
                                          : Icons.play_arrow,
                                      label: _isRunning ? 'Pause' : 'Start',
                                      color: Colors.green,
                                      onPressed: _startTimer,
                                    ),
                                    const SizedBox(width: 16),
                                    _TimerButton(
                                      icon: Icons.stop,
                                      label: 'Reset',
                                      color: Colors.red,
                                      onPressed: _resetTimer,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        // Rest Timer
                        Card(
                          elevation: 8,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: Container(
                            padding: const EdgeInsets.all(30),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFAFAFA),
                              borderRadius: BorderRadius.circular(25),
                            ),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Rest Timer',
                                      style: TextStyle(
                                        color: Colors.grey.shade700,
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.settings),
                                      onPressed: () {
                                        showDialog(
                                          context: context,
                                          builder: (context) => AlertDialog(
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(20),
                                            ),
                                            title: const Text('Set Rest Time'),
                                            content: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                _RestTimeOption(
                                                  label: '30 seconds',
                                                  seconds: 30,
                                                  onTap: () {
                                                    _setRestTime(30);
                                                    Navigator.pop(context);
                                                  },
                                                ),
                                                _RestTimeOption(
                                                  label: '45 seconds',
                                                  seconds: 45,
                                                  onTap: () {
                                                    _setRestTime(45);
                                                    Navigator.pop(context);
                                                  },
                                                ),
                                                _RestTimeOption(
                                                  label: '60 seconds',
                                                  seconds: 60,
                                                  onTap: () {
                                                    _setRestTime(60);
                                                    Navigator.pop(context);
                                                  },
                                                ),
                                                _RestTimeOption(
                                                  label: '90 seconds',
                                                  seconds: 90,
                                                  onTap: () {
                                                    _setRestTime(90);
                                                    Navigator.pop(context);
                                                  },
                                                ),
                                                _RestTimeOption(
                                                  label: '120 seconds',
                                                  seconds: 120,
                                                  onTap: () {
                                                    _setRestTime(120);
                                                    Navigator.pop(context);
                                                  },
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 20),
                                Container(
                                  width: 200,
                                  height: 200,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: const Color(0xFF90CAF9),
                                      width: 4,
                                    ),
                                    color: _isRestMode
                                        ? const Color(0xFF90CAF9).withOpacity(0.3)
                                        : Colors.white,
                                  ),
                                  child: Center(
                                    child: Text(
                                      _formatTime(_restSeconds),
                                      style: TextStyle(
                                        fontSize: 36,
                                        fontWeight: FontWeight.bold,
                                        color: _isRestMode
                                            ? const Color(0xFF212121)
                                            : Colors.grey.shade600,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 20),
                                ElevatedButton.icon(
                                  onPressed: _startRestTimer,
                                  icon: Icon(
                                    _isRestMode ? Icons.stop : Icons.timer,
                                    color: Colors.white,
                                  ),
                                  label: Text(
                                    _isRestMode ? 'Stop Rest' : 'Start Rest',
                                    style: const TextStyle(color: Colors.white),
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF90CAF9),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 32,
                                      vertical: 16,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        // Quick Rest Buttons
                        Card(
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
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Quick Rest',
                                  style: TextStyle(
                                    color: Colors.grey.shade700,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                                  children: [
                                    _QuickRestButton(
                                      label: '30s',
                                      seconds: 30,
                                      onTap: () {
                                        _setRestTime(30);
                                        _startRestTimer();
                                      },
                                    ),
                                    _QuickRestButton(
                                      label: '60s',
                                      seconds: 60,
                                      onTap: () {
                                        _setRestTime(60);
                                        _startRestTimer();
                                      },
                                    ),
                                    _QuickRestButton(
                                      label: '90s',
                                      seconds: 90,
                                      onTap: () {
                                        _setRestTime(90);
                                        _startRestTimer();
                                      },
                                    ),
                                    _QuickRestButton(
                                      label: '2m',
                                      seconds: 120,
                                      onTap: () {
                                        _setRestTime(120);
                                        _startRestTimer();
                                      },
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),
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

class _TimerButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onPressed;

  const _TimerButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, color: Colors.white),
      label: Text(label, style: const TextStyle(color: Colors.white)),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}

class _RestTimeOption extends StatelessWidget {
  final String label;
  final int seconds;
  final VoidCallback onTap;

  const _RestTimeOption({
    required this.label,
    required this.seconds,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(label),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
}

class _QuickRestButton extends StatelessWidget {
  final String label;
  final int seconds;
  final VoidCallback onTap;

  const _QuickRestButton({
    required this.label,
    required this.seconds,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.blue.shade200),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: const Color(0xFF212121),
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}

