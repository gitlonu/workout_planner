import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'views/landing_screen.dart';
import 'views/auth_screen.dart';
import 'views/home_screen.dart';
import 'views/workout_plan_screen.dart';
import 'views/bmi_calculator.dart';
import 'views/water_tracker.dart';
import 'views/workout_history.dart';
import 'views/workout_timer.dart';
import 'views/achievements.dart'; // Add this

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'AI Workout Planner',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.light,
        useMaterial3: true,
        primarySwatch: Colors.blue,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
        primarySwatch: Colors.blue,
      ),
      themeMode: ThemeMode.light,
      initialRoute: '/',
      getPages: [
        GetPage(name: '/', page: () => const LandingScreen()),
        GetPage(name: '/auth', page: () => const AuthScreen()),
        GetPage(name: '/home', page: () => const HomeScreen()),
        GetPage(name: '/workout-plan', page: () => const WorkoutPlanScreen()),
        GetPage(name: '/bmi', page: () => const BMICalculatorScreen()),
        GetPage(name: '/water', page: () => const WaterTrackerScreen()),
        GetPage(
            name: '/workout-history', page: () => const WorkoutHistoryScreen()),
        GetPage(name: '/workout-timer', page: () => const WorkoutTimerScreen()),
        GetPage(
            name: '/achievements',
            page: () => const AchievementsScreen()), // Add this
      ],
    );
  }
}
