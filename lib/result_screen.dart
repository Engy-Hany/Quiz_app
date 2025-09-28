import 'package:flutter/material.dart';
import 'package:quiz_app/home.dart';
import 'package:quiz_app/main.dart'; // or wherever your HomeScreen is

class ResultScreen extends StatelessWidget {
  final int score;
  final int totalQuestions;

  const ResultScreen({
    Key? key,
    required this.score,
    required this.totalQuestions,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool isPassed = score > totalQuestions * 0.6;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  isPassed ? 'Passed!' : 'Failed!',
                  style: const TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Your Score',
                  style: const TextStyle(fontSize: 25, color: Colors.white),
                ),
                const SizedBox(height: 10),
                Text(
                  '$score / $totalQuestions',
                  style: const TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 30),
                Text(
                  "Correct Answers: $score",
                  style: const TextStyle(color: Colors.green, fontSize: 18),
                ),
                Text(
                  "Wrong Answers: ${totalQuestions - score}",
                  style: const TextStyle(color: Colors.red, fontSize: 18),
                ),
                const SizedBox(height: 40),

                // Restart button
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    minimumSize: const Size(200, 60),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => HomeScreen()),
                    );// back to quiz
                  },
                  child: const Text(
                    'Restart Quiz',
                    style: TextStyle(fontSize: 20),
                  ),
                ),
                const SizedBox(height: 20),

                // Home button (optional)
               /* OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.white),
                    minimumSize: const Size(200, 60),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pop(context); // back to home if you have one
                  },
                  child: const Text(
                    'Home',
                    style: TextStyle(fontSize: 20, color: Colors.white),
                  ),
                ),*/
              ],
            ),
          ),
        ),
      ),
    );
  }
}
