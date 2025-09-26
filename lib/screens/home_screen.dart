import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'quiz_screen.dart';
import '../providers/quiz.provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Nauka Tabliczki Mnożenia')),
      body: Center(
        child: ElevatedButton(
          child: Text('Start Quiz'),
          onPressed: () {
            Provider.of<QuizProvider>(context, listen: false).resetQuiz();
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => QuizScreen()),
            );
          },
        ),
      ),
    );
  }
}
