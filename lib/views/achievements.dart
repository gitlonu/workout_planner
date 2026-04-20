import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AchievementsScreen extends StatefulWidget {
  const AchievementsScreen({super.key});

  @override
  State<AchievementsScreen> createState() => _AchievementsScreenState();
}

class _AchievementsScreenState extends State<AchievementsScreen> {
  // User stats (would come from database in real app)
  int _totalWorkouts = 8;
  int _totalMinutes = 245;
  int _currentStreak = 5;
  int _bestStreak = 12;
  int _waterStreak = 3;
  int _workoutPlanGenerated = 2;

  List<Map<String, dynamic>> _achievements = [];

  @override
  void initState() {
    super.initState();
    _loadAchievements();
  }

  void _loadAchievements() {
    _achievements = [
      {
        'id': 1,
        'title': 'First Workout',
        'description': 'Complete your first workout',
        'icon': Icons.fitness_center,
        'color': Colors.blue,
        'required': 1,
        'current': _totalWorkouts >= 1 ? 1 : 0,
        'isUnlocked': _totalWorkouts >= 1,
        'xp': 50,
      },
      {
        'id': 2,
        'title': 'Getting Started',
        'description': 'Complete 5 workouts',
        'icon': Icons.rocket_launch,
        'color': Colors.green,
        'required': 5,
        'current': _totalWorkouts >= 5 ? 5 : _totalWorkouts,
        'isUnlocked': _totalWorkouts >= 5,
        'xp': 100,
      },
      {
        'id': 3,
        'title': 'Dedicated Athlete',
        'description': 'Complete 20 workouts',
        'icon': Icons.emoji_events,
        'color': Colors.orange,
        'required': 20,
        'current': _totalWorkouts >= 20 ? 20 : _totalWorkouts,
        'isUnlocked': _totalWorkouts >= 20,
        'xp': 250,
      },
      {
        'id': 4,
        'title': 'Marathoner',
        'description': 'Reach 500 total workout minutes',
        'icon': Icons.directions_run,
        'color': Colors.purple,
        'required': 500,
        'current': _totalMinutes >= 500 ? 500 : _totalMinutes,
        'isUnlocked': _totalMinutes >= 500,
        'xp': 200,
      },
      {
        'id': 5,
        'title': 'Iron Will',
        'description': 'Maintain a 7-day streak',
        'icon': Icons.local_fire_department,
        'color': Colors.red,
        'required': 7,
        'current': _currentStreak >= 7 ? 7 : _currentStreak,
        'isUnlocked': _currentStreak >= 7,
        'xp': 150,
      },
      {
        'id': 6,
        'title': 'Unstoppable',
        'description': 'Achieve a 30-day streak',
        'icon': Icons.whatshot,
        'color': Colors.deepOrange,
        'required': 30,
        'current': _bestStreak >= 30 ? 30 : _bestStreak,
        'isUnlocked': _bestStreak >= 30,
        'xp': 500,
      },
      {
        'id': 7,
        'title': 'Plan Maker',
        'description': 'Generate your first workout plan',
        'icon': Icons.assignment,
        'color': Colors.teal,
        'required': 1,
        'current': _workoutPlanGenerated >= 1 ? 1 : 0,
        'isUnlocked': _workoutPlanGenerated >= 1,
        'xp': 30,
      },
      {
        'id': 8,
        'title': 'Hydration Hero',
        'description': 'Hit water goal 7 days in a row',
        'icon': Icons.water_drop,
        'color': Colors.cyan,
        'required': 7,
        'current': _waterStreak >= 7 ? 7 : _waterStreak,
        'isUnlocked': _waterStreak >= 7,
        'xp': 80,
      },
      {
        'id': 9,
        'title': 'Perfect Week',
        'description': 'Workout 5 days in one week',
        'icon': Icons.calendar_today,
        'color': Colors.indigo,
        'required': 5,
        'current': 3,
        'isUnlocked': false,
        'xp': 120,
      },
      {
        'id': 10,
        'title': 'Early Bird',
        'description': 'Complete 10 morning workouts',
        'icon': Icons.wb_sunny,
        'color': Colors.amber,
        'required': 10,
        'current': 4,
        'isUnlocked': false,
        'xp': 100,
      },
    ];
  }

  int get _totalXP {
    int total = 0;
    for (var achievement in _achievements) {
      if (achievement['isUnlocked'] == true) {
        total += achievement['xp'] as int;
      }
    }
    return total;
  }

  int get _unlockedCount {
    int count = 0;
    for (var achievement in _achievements) {
      if (achievement['isUnlocked'] == true) {
        count++;
      }
    }
    return count;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    double progress = _unlockedCount / _achievements.length;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title:
            Text("Achievements", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Stats Header
          Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue.shade700, Colors.purple.shade700],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              children: [
                // Total XP
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.stars, color: Colors.amber, size: 30),
                    SizedBox(width: 10),
                    Text(
                      "$_totalXP XP",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 15),

                // Progress Bar
                Row(
                  children: [
                    Expanded(
                      child: LinearProgressIndicator(
                        value: progress,
                        backgroundColor: Colors.white24,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.amber),
                        minHeight: 10,
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    SizedBox(width: 10),
                    Text(
                      "$_unlockedCount/${_achievements.length}",
                      style: TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Text(
                  "Complete achievements to earn XP and level up!",
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),

          // Stats Row
          Padding(
            padding: EdgeInsets.all(16),
            child: Row(
              children: [
                _buildStatCard("Workouts", _totalWorkouts.toString(),
                    Icons.fitness_center, Colors.blue),
                SizedBox(width: 12),
                _buildStatCard("Minutes", _totalMinutes.toString(), Icons.timer,
                    Colors.green),
                SizedBox(width: 12),
                _buildStatCard("Streak", "$_currentStreak",
                    Icons.local_fire_department, Colors.orange),
              ],
            ),
          ),

          // Achievements Grid
          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.all(16),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.9,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: _achievements.length,
              itemBuilder: (context, index) {
                final achievement = _achievements[index];
                return _buildAchievementCard(achievement);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
      String title, String value, IconData icon, Color color) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Expanded(
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 24),
            SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  title,
                  style: TextStyle(fontSize: 11, color: Colors.grey),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAchievementCard(Map<String, dynamic> achievement) {
    final isUnlocked = achievement['isUnlocked'] == true;
    final required = achievement['required'] as int;
    final current = achievement['current'] as int;
    final progress = current / required;
    final color = achievement['color'] as Color;

    return Container(
      decoration: BoxDecoration(
        color: isUnlocked
            ? color.withOpacity(0.15)
            : (Theme.of(context).brightness == Brightness.dark
                ? Colors.grey.shade800
                : Colors.grey.shade100),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isUnlocked ? color : Colors.grey.shade300,
          width: isUnlocked ? 2 : 1,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    achievement['icon'] as IconData,
                    size: 32,
                    color: isUnlocked ? color : Colors.grey,
                  ),
                ),
                if (isUnlocked)
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.check, size: 12, color: Colors.white),
                    ),
                  ),
              ],
            ),
            SizedBox(height: 12),

            // Title
            Text(
              achievement['title'] as String,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: isUnlocked ? color : Colors.grey,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 4),

            // Description
            Text(
              achievement['description'] as String,
              style: TextStyle(fontSize: 10, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 8),

            // Progress Bar (if not unlocked)
            if (!isUnlocked) ...[
              LinearProgressIndicator(
                value: progress,
                backgroundColor: Colors.grey.shade300,
                valueColor: AlwaysStoppedAnimation<Color>(color),
                minHeight: 4,
                borderRadius: BorderRadius.circular(2),
              ),
              SizedBox(height: 4),
              Text(
                "$current/$required",
                style: TextStyle(fontSize: 10, color: Colors.grey),
              ),
            ] else ...[
              // XP Badge
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.amber.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  "+${achievement['xp']} XP",
                  style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: Colors.amber.shade700),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
