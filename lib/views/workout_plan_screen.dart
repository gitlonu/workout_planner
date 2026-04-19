import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WorkoutPlanScreen extends StatefulWidget {
  const WorkoutPlanScreen({super.key});

  @override
  State<WorkoutPlanScreen> createState() => _WorkoutPlanScreenState();
}

class _WorkoutPlanScreenState extends State<WorkoutPlanScreen> {
  // Form controllers
  final TextEditingController weightController = TextEditingController();
  final TextEditingController heightController = TextEditingController();
  final TextEditingController ageController = TextEditingController();

  // Dropdown selections
  String selectedGoal = 'Lose Weight';
  String selectedGender = 'Male';
  String selectedWorkoutDays = '3 days';
  String selectedExperience = 'Beginner';
  String selectedEquipment = 'Full Gym';

  // Options
  final List<String> goals = [
    'Lose Weight',
    'Build Muscle',
    'Get Toned',
    'Improve Endurance',
    'General Fitness'
  ];
  final List<String> genders = ['Male', 'Female', 'Prefer not to say'];
  final List<String> workoutDays = [
    '2 days',
    '3 days',
    '4 days',
    '5 days',
    '6 days'
  ];
  final List<String> experienceLevels = [
    'Beginner',
    'Intermediate',
    'Advanced'
  ];
  final List<String> equipmentOptions = [
    'Full Gym',
    'Home Gym',
    'Dumbbells Only',
    'Bodyweight Only'
  ];

  bool isLoading = false;
  Map<String, dynamic>? workoutPlan;

  void generateWorkoutPlan() {
    // Validate inputs
    if (weightController.text.isEmpty ||
        heightController.text.isEmpty ||
        ageController.text.isEmpty) {
      Get.snackbar(
        "Error",
        "Please fill in all fields",
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    // Simulate API call (will replace with actual AI later)
    Future.delayed(Duration(seconds: 2), () {
      setState(() {
        isLoading = false;
        workoutPlan = _generateMockWorkoutPlan();
      });
    });
  }

  Map<String, dynamic> _generateMockWorkoutPlan() {
    return {
      'calories': _calculateCalories(),
      'protein': _calculateProtein(),
      'workout_split': _getWorkoutSplit(),
      'exercises': _getExercises(),
      'tips': _getTips(),
    };
  }

  int _calculateCalories() {
    double weight = double.tryParse(weightController.text) ?? 70;
    int age = int.tryParse(ageController.text) ?? 25;
    double height = double.tryParse(heightController.text) ?? 170;

    // Simple BMR calculation
    double bmr;
    if (selectedGender == 'Male') {
      bmr = 88.36 + (13.4 * weight) + (4.8 * height) - (5.7 * age);
    } else {
      bmr = 447.6 + (9.2 * weight) + (3.1 * height) - (4.3 * age);
    }

    // Activity multiplier
    double multiplier = selectedWorkoutDays == '2 days'
        ? 1.2
        : selectedWorkoutDays == '3 days'
            ? 1.375
            : selectedWorkoutDays == '4 days'
                ? 1.55
                : selectedWorkoutDays == '5 days'
                    ? 1.725
                    : 1.9;

    double tdee = bmr * multiplier;

    // Adjust for goal
    if (selectedGoal == 'Lose Weight') {
      return (tdee - 500).round();
    } else if (selectedGoal == 'Build Muscle') {
      return (tdee + 300).round();
    } else {
      return tdee.round();
    }
  }

  int _calculateProtein() {
    double weight = double.tryParse(weightController.text) ?? 70;
    if (selectedGoal == 'Build Muscle') {
      return (weight * 2.2).round();
    } else {
      return (weight * 1.6).round();
    }
  }

  String _getWorkoutSplit() {
    if (selectedWorkoutDays == '3 days') {
      return "Push/Pull/Legs Split";
    } else if (selectedWorkoutDays == '4 days') {
      return "Upper/Lower Split";
    } else if (selectedWorkoutDays == '5 days') {
      return "Bro Split (Chest, Back, Shoulders, Legs, Arms)";
    } else {
      return "Full Body Workout";
    }
  }

  List<Map<String, String>> _getExercises() {
    if (selectedGoal == 'Build Muscle') {
      return [
        {
          'name': 'Bench Press',
          'sets': '4',
          'reps': '8-10',
          'rest': '60-90 sec'
        },
        {'name': 'Pull Ups', 'sets': '4', 'reps': '6-8', 'rest': '60-90 sec'},
        {'name': 'Squats', 'sets': '4', 'reps': '8-10', 'rest': '60-90 sec'},
        {
          'name': 'Overhead Press',
          'sets': '3',
          'reps': '8-12',
          'rest': '60 sec'
        },
        {'name': 'Deadlifts', 'sets': '3', 'reps': '5-8', 'rest': '90 sec'},
      ];
    } else if (selectedGoal == 'Lose Weight') {
      return [
        {
          'name': 'Jumping Jacks',
          'sets': '3',
          'reps': '30 sec',
          'rest': '15 sec'
        },
        {'name': 'Burpees', 'sets': '3', 'reps': '10-12', 'rest': '30 sec'},
        {
          'name': 'Mountain Climbers',
          'sets': '3',
          'reps': '30 sec',
          'rest': '15 sec'
        },
        {'name': 'High Knees', 'sets': '3', 'reps': '30 sec', 'rest': '15 sec'},
        {'name': 'Push Ups', 'sets': '3', 'reps': '10-15', 'rest': '30 sec'},
      ];
    } else {
      return [
        {'name': 'Push Ups', 'sets': '3', 'reps': '12-15', 'rest': '45 sec'},
        {'name': 'Squats', 'sets': '3', 'reps': '15-20', 'rest': '45 sec'},
        {
          'name': 'Lunges',
          'sets': '3',
          'reps': '12-15 per leg',
          'rest': '45 sec'
        },
        {'name': 'Plank', 'sets': '3', 'reps': '30-45 sec', 'rest': '30 sec'},
        {
          'name': 'Glute Bridges',
          'sets': '3',
          'reps': '15-20',
          'rest': '45 sec'
        },
      ];
    }
  }

  List<String> _getTips() {
    return [
      "Stay hydrated - drink at least 3L of water daily",
      "Get 7-9 hours of sleep for optimal recovery",
      "Warm up for 5-10 minutes before each workout",
      "Cool down and stretch after workouts",
      "Track your progress to stay motivated",
    ];
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          "Workout Plan",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: isLoading
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 20),
                  Text(
                    "Generating your personalized plan...",
                    style: TextStyle(color: Colors.blue.shade700),
                  ),
                ],
              ),
            )
          : workoutPlan == null
              ? _buildForm(isDark)
              : _buildWorkoutPlan(isDark),
    );
  }

  Widget _buildForm(bool isDark) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Center(
            child: Icon(
              Icons.fitness_center,
              size: 60,
              color: Colors.blue.shade700,
            ),
          ),
          SizedBox(height: 10),
          Center(
            child: Text(
              "Tell us about yourself",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : Colors.blue.shade900,
              ),
            ),
          ),
          Center(
            child: Text(
              "We'll create a personalized plan just for you",
              style: TextStyle(color: Colors.grey.shade600),
            ),
          ),
          SizedBox(height: 30),

          // Goal Selection
          Text("What's your main goal?",
              style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(12),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: selectedGoal,
                isExpanded: true,
                items: goals.map((goal) {
                  return DropdownMenuItem(value: goal, child: Text(goal));
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedGoal = value!;
                  });
                },
              ),
            ),
          ),
          SizedBox(height: 20),

          // Gender
          Text("Gender", style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(12),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: selectedGender,
                isExpanded: true,
                items: genders.map((gender) {
                  return DropdownMenuItem(value: gender, child: Text(gender));
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedGender = value!;
                  });
                },
              ),
            ),
          ),
          SizedBox(height: 20),

          // Age, Weight, Height Row
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: ageController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Age",
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)),
                    prefixIcon: Icon(Icons.cake),
                  ),
                ),
              ),
              SizedBox(width: 15),
              Expanded(
                child: TextField(
                  controller: weightController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Weight (kg)",
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)),
                    prefixIcon: Icon(Icons.monitor_weight),
                  ),
                ),
              ),
              SizedBox(width: 15),
              Expanded(
                child: TextField(
                  controller: heightController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Height (cm)",
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)),
                    prefixIcon: Icon(Icons.height),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 20),

          // Workout Days
          Text("How many days can you work out?",
              style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(12),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: selectedWorkoutDays,
                isExpanded: true,
                items: workoutDays.map((days) {
                  return DropdownMenuItem(value: days, child: Text(days));
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedWorkoutDays = value!;
                  });
                },
              ),
            ),
          ),
          SizedBox(height: 20),

          // Experience Level
          Text("Your experience level",
              style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(12),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: selectedExperience,
                isExpanded: true,
                items: experienceLevels.map((level) {
                  return DropdownMenuItem(value: level, child: Text(level));
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedExperience = value!;
                  });
                },
              ),
            ),
          ),
          SizedBox(height: 20),

          // Equipment Available
          Text("What equipment do you have?",
              style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(12),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: selectedEquipment,
                isExpanded: true,
                items: equipmentOptions.map((equip) {
                  return DropdownMenuItem(value: equip, child: Text(equip));
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedEquipment = value!;
                  });
                },
              ),
            ),
          ),
          SizedBox(height: 30),

          // Generate Button
          SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton(
              onPressed: generateWorkoutPlan,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade700,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                "Generate My Plan",
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWorkoutPlan(bool isDark) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Success Header
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue.shade700, Colors.blue.shade500],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                Icon(Icons.celebration, size: 50, color: Colors.white),
                SizedBox(height: 10),
                Text(
                  "Your Personalized Plan is Ready!",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 10),
                Text(
                  "Based on your goals and preferences",
                  style: TextStyle(color: Colors.white70),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          SizedBox(height: 20),

          // Nutrition Section
          Text(
            "Nutrition Guidelines",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : Colors.blue.shade900,
            ),
          ),
          SizedBox(height: 10),
          Row(
            children: [
              _buildNutritionCard("Calories", "${workoutPlan!['calories']}",
                  Icons.local_fire_department, Colors.orange),
              SizedBox(width: 10),
              _buildNutritionCard("Protein", "${workoutPlan!['protein']}g",
                  Icons.fitness_center, Colors.green),
              SizedBox(width: 10),
              _buildNutritionCard(
                  "Goal", selectedGoal, Icons.flag, Colors.blue),
            ],
          ),
          SizedBox(height: 20),

          // Workout Split
          Text(
            "Workout Split",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : Colors.blue.shade900,
            ),
          ),
          SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              workoutPlan!['workout_split'],
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue.shade800),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: 20),

          // Sample Exercises
          Text(
            "Sample Exercises",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : Colors.blue.shade900,
            ),
          ),
          SizedBox(height: 10),
          ...(workoutPlan!['exercises'] as List<Map<String, String>>)
              .map((exercise) {
            return Card(
              margin: EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.blue.shade100,
                  child: Icon(Icons.fitness_center,
                      size: 20, color: Colors.blue.shade700),
                ),
                title: Text(exercise['name']!,
                    style: TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(
                    "${exercise['sets']} sets x ${exercise['reps']} reps • Rest: ${exercise['rest']}"),
                trailing: Icon(Icons.chevron_right, color: Colors.grey),
              ),
            );
          }).toList(),
          SizedBox(height: 20),

          // Tips
          Text(
            "Pro Tips",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : Colors.blue.shade900,
            ),
          ),
          SizedBox(height: 10),
          ...(workoutPlan!['tips'] as List<String>).map((tip) {
            return Padding(
              padding: EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.check_circle, size: 18, color: Colors.green),
                  SizedBox(width: 10),
                  Expanded(child: Text(tip)),
                ],
              ),
            );
          }).toList(),
          SizedBox(height: 30),

          // Regenerate Button
          SizedBox(
            width: double.infinity,
            height: 50,
            child: OutlinedButton(
              onPressed: () {
                setState(() {
                  workoutPlan = null;
                });
              },
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: Colors.blue.shade700),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                "Generate New Plan",
                style: TextStyle(color: Colors.blue.shade700),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNutritionCard(
      String title, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 24),
            SizedBox(height: 5),
            Text(
              value,
              style: TextStyle(
                  fontSize: 18, fontWeight: FontWeight.bold, color: color),
            ),
            Text(
              title,
              style: TextStyle(fontSize: 11, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
