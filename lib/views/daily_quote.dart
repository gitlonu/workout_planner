import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DailyQuoteCard extends StatefulWidget {
  const DailyQuoteCard({super.key});

  @override
  State<DailyQuoteCard> createState() => _DailyQuoteCardState();
}

class _DailyQuoteCardState extends State<DailyQuoteCard> {
  late String _currentQuote;
  late String _currentAuthor;

  final List<Map<String, String>> _quotes = [
    {
      "quote": "The only bad workout is the one that didn't happen.",
      "author": "Unknown"
    },
    {"quote": "Don't wish for it, work for it.", "author": "Unknown"},
    {
      "quote":
          "Your body can stand almost anything. It's your mind you have to convince.",
      "author": "Unknown"
    },
    {
      "quote":
          "The pain you feel today will be the strength you feel tomorrow.",
      "author": "Unknown"
    },
    {"quote": "Success starts with self-discipline.", "author": "Unknown"},
    {
      "quote": "Make your body the sexiest outfit you own.",
      "author": "Unknown"
    },
    {
      "quote":
          "Fitness is not about being better than someone else. It's about being better than you used to be.",
      "author": "Unknown"
    },
    {
      "quote": "The difference between try and triumph is a little umph.",
      "author": "Unknown"
    },
    {
      "quote": "You don't have to be extreme, just consistent.",
      "author": "Unknown"
    },
    {
      "quote": "Take care of your body. It's the only place you have to live.",
      "author": "Jim Rohn"
    },
    {
      "quote": "The hardest lift of all is your butt off the couch.",
      "author": "Unknown"
    },
    {
      "quote": "Small daily improvements over time lead to stunning results.",
      "author": "Robin Sharma"
    },
  ];

  @override
  void initState() {
    super.initState();
    _loadQuoteOfTheDay();
  }

  void _loadQuoteOfTheDay() {
    final dayOfYear =
        DateTime.now().difference(DateTime(DateTime.now().year, 1, 1)).inDays;
    final index = dayOfYear % _quotes.length;
    setState(() {
      _currentQuote = _quotes[index]['quote']!;
      _currentAuthor = _quotes[index]['author']!;
    });
  }

  void _refreshQuote() {
    final randomIndex = DateTime.now().millisecondsSinceEpoch % _quotes.length;
    setState(() {
      _currentQuote = _quotes[randomIndex]['quote']!;
      _currentAuthor = _quotes[randomIndex]['author']!;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.orange.shade400,
            const Color.fromARGB(255, 176, 141, 131)
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(Icons.format_quote,
                  color: const Color.fromARGB(255, 62, 28, 63), size: 30),
              SizedBox(width: 10),
              Text(
                "Daily Motivation",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Spacer(),
              IconButton(
                icon: Icon(Icons.refresh, color: Colors.white, size: 20),
                onPressed: _refreshQuote,
              ),
            ],
          ),
          SizedBox(height: 15),
          Text(
            _currentQuote,
            style: TextStyle(
              fontSize: 16,
              fontStyle: FontStyle.italic,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 10),
          Text(
            "- $_currentAuthor",
            style: TextStyle(
              fontSize: 13,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }
}
