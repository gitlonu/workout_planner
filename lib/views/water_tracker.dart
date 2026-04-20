import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WaterTrackerScreen extends StatefulWidget {
  const WaterTrackerScreen({super.key});

  @override
  State<WaterTrackerScreen> createState() => _WaterTrackerScreenState();
}

class _WaterTrackerScreenState extends State<WaterTrackerScreen> {
  int _glasses = 0;
  final int _goal = 8;

  // Motivational messages based on progress
  String get _motivationMessage {
    if (_glasses == 0) return "🌅 Start your hydration journey!";
    if (_glasses < 4) return "💪 Great start! Keep going!";
    if (_glasses < 6) return "🌟 You're doing amazing!";
    if (_glasses < 8) return "🎯 Almost there! So close!";
    return "🏆 Perfect! You crushed your goal!";
  }

  String get _nextMilestone {
    if (_glasses < 4) return "${4 - _glasses} more to reach 4 glasses";
    if (_glasses < 6) return "${6 - _glasses} more to reach 6 glasses";
    if (_glasses < 8) return "${8 - _glasses} more to reach your goal";
    return "Goal achieved! Stay hydrated!";
  }

  void _addWater() {
    if (_glasses < _goal) {
      setState(() {
        _glasses++;
      });

      // Show celebration snackbar when reaching goal
      if (_glasses == _goal) {
        Get.snackbar(
          "🎉 Congratulations! 🎉",
          "You've reached your daily water goal!",
          backgroundColor: Colors.green,
          colorText: Colors.white,
          duration: Duration(seconds: 3),
          icon: Icon(Icons.emoji_events, color: Colors.white),
        );
      }
    }
  }

  void _removeWater() {
    if (_glasses > 0) {
      setState(() {
        _glasses--;
      });
    }
  }

  void _reset() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Reset Progress"),
        content: Text("Are you sure you want to reset your water intake?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _glasses = 0;
              });
              Navigator.pop(context);
              Get.snackbar("Reset", "Water intake has been reset",
                  snackPosition: SnackPosition.BOTTOM);
            },
            child: Text("Reset", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    double progress = _glasses / _goal;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          "Water Intake",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue.shade700,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.refresh, color: Colors.white),
            onPressed: _reset,
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.blue.shade50,
              Colors.white,
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [
                  // Animated Wave Icon
                  TweenAnimationBuilder(
                    tween: Tween<double>(begin: 0, end: 1),
                    duration: Duration(milliseconds: 500),
                    builder: (context, value, child) {
                      return Transform.scale(
                        scale: value,
                        child: child,
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.blue.shade200,
                            blurRadius: 30,
                            spreadRadius: 5,
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.water_drop,
                        size: 90,
                        color: Colors.blue.shade400,
                      ),
                    ),
                  ),

                  SizedBox(height: 10),

                  // Title
                  Text(
                    "Daily Hydration",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.blue.shade900,
                    ),
                  ),

                  SizedBox(height: 5),

                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade100,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      "Goal: $_goal glasses",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.blue.shade700,
                      ),
                    ),
                  ),

                  SizedBox(height: 30),

                  // Main Progress Circle
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 220,
                        height: 220,
                        child: CircularProgressIndicator(
                          value: progress,
                          strokeWidth: 18,
                          backgroundColor: Colors.grey.shade200,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            _glasses == _goal
                                ? Colors.green.shade400
                                : Colors.blue.shade400,
                          ),
                        ),
                      ),
                      Column(
                        children: [
                          Text(
                            "$_glasses",
                            style: TextStyle(
                              fontSize: 56,
                              fontWeight: FontWeight.bold,
                              color: _glasses == _goal
                                  ? Colors.green.shade700
                                  : Colors.blue.shade700,
                            ),
                          ),
                          Text(
                            "glasses",
                            style: TextStyle(
                                fontSize: 16, color: Colors.grey.shade600),
                          ),
                          SizedBox(height: 8),
                          if (progress < 1)
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.blue.shade100,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                "${(_goal - _glasses)} left",
                                style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.blue.shade700),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),

                  SizedBox(height: 30),

                  // Motivational Message Card
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.blue.shade100, Colors.blue.shade50],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      children: [
                        Text(
                          _motivationMessage,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.blue.shade800,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 8),
                        Text(
                          _nextMilestone,
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.blue.shade600,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 30),

                  // Water Glasses Grid
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: isDark ? Colors.grey.shade800 : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          blurRadius: 10,
                          offset: Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Text(
                          "Tap + each time you drink",
                          style: TextStyle(fontSize: 14, color: Colors.grey),
                        ),
                        SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Minus Button
                            Material(
                              elevation: 4,
                              shape: CircleBorder(),
                              color: Colors.red.shade100,
                              child: InkWell(
                                onTap: _removeWater,
                                customBorder: CircleBorder(),
                                child: Container(
                                  width: 65,
                                  height: 65,
                                  child: Icon(Icons.remove,
                                      color: Colors.red, size: 32),
                                ),
                              ),
                            ),

                            SizedBox(width: 30),

                            // Add Button
                            Material(
                              elevation: 8,
                              shape: CircleBorder(),
                              color: Colors.blue.shade400,
                              child: InkWell(
                                onTap: _addWater,
                                customBorder: CircleBorder(),
                                child: Container(
                                  width: 80,
                                  height: 80,
                                  child: Icon(Icons.add,
                                      color: Colors.white, size: 40),
                                ),
                              ),
                            ),

                            SizedBox(width: 30),

                            // Quick Add +4 Button
                            Material(
                              elevation: 4,
                              shape: CircleBorder(),
                              color: Colors.green.shade100,
                              child: InkWell(
                                onTap: () {
                                  for (int i = 0;
                                      i < 4 && _glasses < _goal;
                                      i++) {
                                    _addWater();
                                  }
                                },
                                customBorder: CircleBorder(),
                                child: Container(
                                  width: 65,
                                  height: 65,
                                  child: Icon(Icons.add,
                                      color: Colors.green, size: 32),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 15),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text("-1", style: TextStyle(fontSize: 12)),
                            SizedBox(width: 70),
                            Text("+1",
                                style: TextStyle(
                                    fontSize: 12, fontWeight: FontWeight.bold)),
                            SizedBox(width: 70),
                            Text("+4", style: TextStyle(fontSize: 12)),
                          ],
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 30),

                  // Health Benefits Section
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.favorite,
                                color: Colors.green.shade600, size: 20),
                            SizedBox(width: 8),
                            Text(
                              "Health Benefits of Water",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: Colors.green.shade800,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 12),
                        _buildBenefitItem("💪", "Improves workout performance"),
                        _buildBenefitItem("🧠", "Boosts brain function"),
                        _buildBenefitItem("🔥", "Helps with weight loss"),
                        _buildBenefitItem("✨", "Makes skin healthier"),
                      ],
                    ),
                  ),

                  SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBenefitItem(String emoji, String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Text(emoji, style: TextStyle(fontSize: 18)),
          SizedBox(width: 10),
          Text(text,
              style: TextStyle(fontSize: 13, color: Colors.grey.shade700)),
        ],
      ),
    );
  }
}
