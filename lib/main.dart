import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:gym_app/pages/welcome_page.dart';
import 'package:gym_app/pages/login_page.dart';
import 'package:gym_app/pages/home_page.dart';
import 'package:gym_app/pages/classes_page.dart';
import 'package:gym_app/pages/schedule_page.dart';
import 'package:gym_app/pages/trainers_page.dart';
import 'package:gym_app/pages/profile_page.dart';
import 'package:gym_app/pages/workout_plans_page.dart';
import 'package:gym_app/pages/nutrition_page.dart';
import 'package:gym_app/pages/progress_page.dart';
import 'package:gym_app/pages/timer_page.dart';
import 'package:gym_app/pages/workout_log_page.dart';
import 'package:gym_app/pages/statistics_page.dart';
import 'package:gym_app/pages/exercise_library_page.dart';
import 'package:gym_app/pages/achievements_page.dart';
import 'package:gym_app/pages/settings_page.dart';
import 'package:gym_app/pages/bmi_calculator_page.dart';
import 'package:gym_app/pages/register_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const GymApp());
}

class GymApp extends StatefulWidget {
  const GymApp({super.key});

  @override
  State<GymApp> createState() => _GymAppState();
}

class _GymAppState extends State<GymApp> {
  bool _isDarkMode = false;

  @override
  void initState() {
    super.initState();
    _loadThemeMode();
  }

  Future<void> _loadThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _isDarkMode = prefs.getBool('darkMode') ?? false;
    });
  }

  void toggleTheme(bool isDark) async {
    setState(() {
      _isDarkMode = isDark;
    });
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('darkMode', isDark);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gym App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blueAccent,
        fontFamily: 'Roboto',
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blueAccent,
        fontFamily: 'Roboto',
        brightness: Brightness.dark,
      ),
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      initialRoute: '/',
      routes: {
        '/': (context) => const WelcomePage(),
        '/login': (context) => const LoginPage(),
        '/register': (context) => const RegisterPage(),
        '/home': (context) => const HomePage(),
        '/classes': (context) => const ClassesPage(),
        '/schedule': (context) => const SchedulePage(),
        '/trainers': (context) => const TrainersPage(),
        '/profile': (context) => const ProfilePage(),
        '/workouts': (context) => const WorkoutPlansPage(),
        '/nutrition': (context) => const NutritionPage(),
        '/progress': (context) => const ProgressPage(),
        '/timer': (context) => const TimerPage(),
        '/workout-log': (context) => const WorkoutLogPage(),
        '/statistics': (context) => const StatisticsPage(),
        '/exercise-library': (context) => const ExerciseLibraryPage(),
        '/achievements': (context) => const AchievementsPage(),
        '/settings': (context) =>
            SettingsPage(onThemeChanged: toggleTheme, isDarkMode: _isDarkMode),
        '/bmi-calculator': (context) => const BMICalculatorPage(),
      },
    );
  }
}
