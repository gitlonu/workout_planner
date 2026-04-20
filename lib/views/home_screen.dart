import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:workout_planner/views/achievements.dart';
import 'package:workout_planner/views/workout_timer.dart';
import 'workout_plan_screen.dart';
import 'bmi_calculator.dart';
import 'water_tracker.dart';
import 'workout_history.dart';
import 'daily_quote.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text("Workout Dashboard",
            style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
        centerTitle: true,
        actions: [
          IconButton(
              icon: Icon(Icons.logout), onPressed: () => Get.offAllNamed("/")),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // Daily Quote Card
            DailyQuoteCard(),
            SizedBox(height: 20),

            // Stats Row
            Row(
              children: [
                Expanded(
                    child: _buildStatCard(
                        "Workouts",
                        "0",
                        Icons.fitness_center,
                        Colors.blue,
                        () => Get.to(() => WorkoutHistoryScreen()))),
                SizedBox(width: 12),
                Expanded(
                    child: _buildStatCard("Streak", "0",
                        Icons.local_fire_department, Colors.orange, () {})),
                SizedBox(width: 12),
                Expanded(
                    child: _buildStatCard(
                        "Points", "0", Icons.stars, Colors.green, () {})),
              ],
            ),
            SizedBox(height: 20),

            // Feature Grid
            GridView.count(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 1.1,
              children: [
                _buildFeatureCard(
                  icon: Icons.fitness_center,
                  title: "Workout Plan",
                  color: Colors.blue,
                  onTap: () => Get.to(() => WorkoutPlanScreen()),
                ),
                _buildFeatureCard(
                  icon: Icons.history,
                  title: "Workout History",
                  color: Colors.purple,
                  onTap: () => Get.to(() => WorkoutHistoryScreen()),
                ),
                _buildFeatureCard(
                  icon: Icons.calculate,
                  title: "BMI Calculator",
                  color: Colors.green,
                  onTap: () => Get.to(() => BMICalculatorScreen()),
                ),
                _buildFeatureCard(
                  icon: Icons.water_drop,
                  title: "Water Tracker",
                  color: Colors.cyan,
                  onTap: () => Get.to(() => WaterTrackerScreen()),
                ),
                _buildFeatureCard(
                  icon: Icons.timer,
                  title: "Workout Timer",
                  color: Colors.orange,
                  onTap: () => Get.to(() => WorkoutTimerScreen()),
                ),
                _buildFeatureCard(
                  icon: Icons.emoji_events,
                  title: "Achievements",
                  color: Colors.amber,
                  onTap: () => Get.to(() => AchievementsScreen()),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color,
      VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 24),
            SizedBox(height: 5),
            Text(value,
                style: TextStyle(
                    fontSize: 20, fontWeight: FontWeight.bold, color: color)),
            Text(title, style: TextStyle(fontSize: 11, color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureCard({
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: color),
            SizedBox(height: 10),
            Text(
              title,
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
