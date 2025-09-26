import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'quiz_screen.dart';
import '../providers/quiz.provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final quizProvider = Provider.of<QuizProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text('Nauka Tabliczki Mnożenia')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Wybierz poziom trudności',
              style: TextStyle(fontSize: 22),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: quizProvider.difficulty == Difficulty.easy
                        ? Colors.green
                        : null,
                  ),
                  child: Text('Łatwy'),
                  onPressed: () {
                    quizProvider.setDifficulty(Difficulty.easy);
                  },
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: quizProvider.difficulty == Difficulty.medium
                        ? Colors.orange
                        : null,
                  ),
                  child: Text('Średni'),
                  onPressed: () {
                    quizProvider.setDifficulty(Difficulty.medium);
                  },
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: quizProvider.difficulty == Difficulty.hard
                        ? Colors.red
                        : null,
                  ),
                  child: Text('Trudny'),
                  onPressed: () {
                    quizProvider.setDifficulty(Difficulty.hard);
                  },
                ),
              ],
            ),
            SizedBox(height: 40),
            ElevatedButton(
              child: Text('Start Quiz'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => QuizScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
