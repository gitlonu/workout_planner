import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WorkoutTimerScreen extends StatefulWidget {
  const WorkoutTimerScreen({super.key});

  @override
  State<WorkoutTimerScreen> createState() => _WorkoutTimerScreenState();
}

class _WorkoutTimerScreenState extends State<WorkoutTimerScreen> {
  // Timer variables
  int _seconds = 0;
  bool _isRunning = false;
  String _mode = "Stopwatch";

  // Countdown variables
  int _countdownSeconds = 300;
  final TextEditingController _countdownController =
      TextEditingController(text: "5:00");

  // Exercise timer variables
  int _workSeconds = 45;
  int _restSeconds = 15;
  int _currentExerciseSeconds = 45;
  int _currentRound = 1;
  int _totalRounds = 3;
  bool _isWorkTime = true;
  String _currentExercise = "Push-ups";

  final TextEditingController _workController =
      TextEditingController(text: "45");
  final TextEditingController _restController =
      TextEditingController(text: "15");
  final TextEditingController _roundsController =
      TextEditingController(text: "3");

  final List<String> _exercises = [
    "Push-ups",
    "Squats",
    "Lunges",
    "Plank",
    "Jumping Jacks",
    "Mountain Climbers",
    "Burpees",
    "Sit-ups",
    "Dips",
    "High Knees"
  ];

  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _workController.addListener(_updateWorkTime);
    _restController.addListener(_updateRestTime);
    _roundsController.addListener(_updateRounds);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _countdownController.dispose();
    _workController.dispose();
    _restController.dispose();
    _roundsController.dispose();
    super.dispose();
  }

  void _startTimer() {
    if (_isRunning) return;

    _isRunning = true;
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        if (_mode == "Stopwatch") {
          _seconds++;
        } else if (_mode == "Countdown") {
          if (_countdownSeconds > 0) {
            _countdownSeconds--;
          } else {
            _stopTimer();
            _showTimeUpDialog("Countdown finished!");
          }
        } else if (_mode == "Exercise") {
          if (_currentExerciseSeconds > 0) {
            _currentExerciseSeconds--;
          } else {
            _switchWorkRest();
          }
        }
      });
    });
  }

  void _stopTimer() {
    _timer?.cancel();
    _isRunning = false;
  }

  void _resetTimer() {
    _stopTimer();
    setState(() {
      if (_mode == "Stopwatch") {
        _seconds = 0;
      } else if (_mode == "Countdown") {
        _parseCountdownInput();
      } else if (_mode == "Exercise") {
        _resetExerciseTimer();
      }
    });
  }

  void _parseCountdownInput() {
    String input = _countdownController.text;
    if (input.contains(':')) {
      var parts = input.split(':');
      int minutes = int.tryParse(parts[0]) ?? 0;
      int seconds = int.tryParse(parts[1]) ?? 0;
      _countdownSeconds = (minutes * 60) + seconds;
    } else {
      _countdownSeconds = int.tryParse(input) ?? 300;
    }
    _countdownController.text = _formatTime(_countdownSeconds);
  }

  void _showTimeUpDialog(String message) {
    Get.dialog(
      AlertDialog(
        title: Text("Time's Up! 🎉"),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () {
              Get.back();
              _resetTimer();
            },
            child: Text("OK"),
          ),
        ],
      ),
    );
  }

  String _formatTime(int seconds) {
    int minutes = seconds ~/ 60;
    int remainingSeconds = seconds % 60;
    return "${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}";
  }

  void _switchWorkRest() {
    if (_isWorkTime) {
      _isWorkTime = false;
      _currentExerciseSeconds = _restSeconds;
      Get.snackbar(
        "Rest Time! 🧘",
        "Take a ${_restSeconds} second break",
        backgroundColor: Colors.orange,
        colorText: Colors.white,
        duration: Duration(seconds: 2),
      );
    } else {
      _isWorkTime = true;
      _currentExerciseSeconds = _workSeconds;
      _currentRound++;

      if (_currentRound > _totalRounds) {
        _stopTimer();
        _showTimeUpDialog(
            "Great job! You completed all $_totalRounds rounds! 💪");
        setState(() {
          _currentRound = 1;
        });
      } else {
        int randomIndex =
            DateTime.now().millisecondsSinceEpoch % _exercises.length;
        _currentExercise = _exercises[randomIndex];
        Get.snackbar(
          "Next Exercise! 💪",
          "Round $_currentRound: $_currentExercise",
          backgroundColor: Colors.green,
          colorText: Colors.white,
          duration: Duration(seconds: 2),
        );
      }
    }
    setState(() {});
  }

  void _resetExerciseTimer() {
    _stopTimer();
    setState(() {
      _currentExerciseSeconds = _workSeconds;
      _isWorkTime = true;
      _currentRound = 1;
    });
  }

  void _updateWorkTime() {
    int newTime = int.tryParse(_workController.text) ?? 45;
    setState(() {
      _workSeconds = newTime.clamp(5, 180);
      if (!_isRunning && _isWorkTime) {
        _currentExerciseSeconds = _workSeconds;
      }
    });
  }

  void _updateRestTime() {
    int newTime = int.tryParse(_restController.text) ?? 15;
    setState(() {
      _restSeconds = newTime.clamp(5, 60);
      if (!_isRunning && !_isWorkTime) {
        _currentExerciseSeconds = _restSeconds;
      }
    });
  }

  void _updateRounds() {
    int newRounds = int.tryParse(_roundsController.text) ?? 3;
    setState(() {
      _totalRounds = newRounds.clamp(1, 10);
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text("Workout Timer",
            style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Mode Selection Tabs
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  _buildModeTab("Stopwatch", Icons.timer),
                  SizedBox(width: 8),
                  _buildModeTab("Countdown", Icons.hourglass_empty),
                  SizedBox(width: 8),
                  _buildModeTab("Exercise", Icons.fitness_center),
                ],
              ),
            ),

            // Timer Display
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: 20),
                    if (_mode == "Stopwatch")
                      _buildTimerDisplay(_formatTime(_seconds), Colors.blue),
                    if (_mode == "Countdown")
                      _buildTimerDisplay(
                          _formatTime(_countdownSeconds), Colors.orange),
                    if (_mode == "Exercise") _buildExerciseDisplay(),

                    SizedBox(height: 30),

                    // Control Buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildControlButton(
                          icon: _isRunning ? Icons.pause : Icons.play_arrow,
                          color: _isRunning ? Colors.orange : Colors.green,
                          onTap: _isRunning ? _stopTimer : _startTimer,
                        ),
                        SizedBox(width: 40),
                        _buildControlButton(
                          icon: Icons.refresh,
                          color: Colors.red,
                          onTap: _resetTimer,
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                  ],
                ),
              ),
            ),

            // Settings Panel
            if (_mode != "Stopwatch")
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: isDark ? Colors.grey.shade800 : Colors.grey.shade100,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                child: _mode == "Countdown"
                    ? _buildCountdownSettings()
                    : _buildExerciseSettings(),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildModeTab(String title, IconData icon) {
    bool isActive = _mode == title;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          _stopTimer();
          setState(() {
            _mode = title;
            _resetTimer();
          });
        },
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isActive
                ? Colors.blue.shade700
                : (Theme.of(context).brightness == Brightness.dark
                    ? Colors.grey.shade800
                    : Colors.grey.shade200),
            borderRadius: BorderRadius.circular(30),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon,
                  color: isActive ? Colors.white : Colors.grey, size: 18),
              SizedBox(width: 6),
              Text(
                title,
                style: TextStyle(
                  color: isActive ? Colors.white : Colors.grey,
                  fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTimerDisplay(String time, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        shape: BoxShape.circle,
      ),
      child: Text(
        time,
        style: TextStyle(
          fontSize: 48,
          fontWeight: FontWeight.bold,
          fontFamily: 'monospace',
          color: color,
        ),
      ),
    );
  }

  Widget _buildExerciseDisplay() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
          decoration: BoxDecoration(
            color: _isWorkTime
                ? Colors.green.withOpacity(0.1)
                : Colors.orange.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Column(
            children: [
              Text(
                _formatTime(_currentExerciseSeconds),
                style: TextStyle(
                  fontSize: 44,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'monospace',
                  color: _isWorkTime ? Colors.green : Colors.orange,
                ),
              ),
              SizedBox(height: 8),
              Text(
                _isWorkTime ? "WORK 💪" : "REST 🧘",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: _isWorkTime ? Colors.green : Colors.orange,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 16),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.blue.shade100,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              Text(
                "Round $_currentRound of $_totalRounds",
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue.shade800),
              ),
              Text(
                _currentExercise,
                style: TextStyle(fontSize: 13, color: Colors.blue.shade600),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCountdownSettings() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          "Set Timer",
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _countdownController,
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  hintText: "MM:SS or seconds",
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  isDense: true,
                ),
                onSubmitted: (_) {
                  _parseCountdownInput();
                  _resetTimer();
                },
              ),
            ),
            SizedBox(width: 8),
            ElevatedButton(
              onPressed: () {
                _parseCountdownInput();
                _resetTimer();
              },
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              ),
              child: Text("Set", style: TextStyle(fontSize: 12)),
            ),
          ],
        ),
        SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [
            _buildQuickSetButton("1 min", 60),
            _buildQuickSetButton("3 min", 180),
            _buildQuickSetButton("5 min", 300),
            _buildQuickSetButton("10 min", 600),
          ],
        ),
      ],
    );
  }

  Widget _buildExerciseSettings() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          "Exercise Settings",
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _workController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Work (sec)",
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  isDense: true,
                ),
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: TextField(
                controller: _restController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Rest (sec)",
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  isDense: true,
                ),
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: TextField(
                controller: _roundsController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Rounds",
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  isDense: true,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 10),
        ElevatedButton.icon(
          onPressed: _resetExerciseTimer,
          icon: Icon(Icons.refresh, size: 16),
          label: Text("Reset", style: TextStyle(fontSize: 12)),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orange,
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          ),
        ),
      ],
    );
  }

  Widget _buildQuickSetButton(String label, int seconds) {
    return ElevatedButton(
      onPressed: () {
        _countdownSeconds = seconds;
        _countdownController.text = _formatTime(seconds);
        _resetTimer();
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.grey.shade300,
        foregroundColor: Colors.black,
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        minimumSize: Size(0, 32),
      ),
      child: Text(label, style: TextStyle(fontSize: 11)),
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: color.withOpacity(0.2),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: color, size: 32),
      ),
    );
  }
}
