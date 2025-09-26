import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/quiz.provider.dart';
import 'home_screen.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final score = Provider.of<QuizProvider>(context, listen: false).score;
    return Scaffold(
      appBar: AppBar(title: Text('Wynik')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Twój wynik: $score / 20', style: TextStyle(fontSize: 28)),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text('Spróbuj ponownie'),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => HomeScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
