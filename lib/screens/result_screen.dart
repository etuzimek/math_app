import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/quiz.provider.dart';
import 'home_screen.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final quizProvider = Provider.of<QuizProvider>(context, listen: false);
    final wrongAnswers = quizProvider.wrongAnswers;

    return Scaffold(
      appBar: AppBar(title: Text('Wynik')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text('Twój wynik: ${quizProvider.score} / 20',
                  style: TextStyle(fontSize: 28)),
              SizedBox(height: 20),
              if (wrongAnswers.isNotEmpty)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Błędne odpowiedzi:',
                        style: TextStyle(fontSize: 22, color: Colors.red)),
                    SizedBox(height: 10),
                    ...wrongAnswers.map((item) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4.0),
                          child: Text(
                              '${item['question']} = ${item['correct']} (Twoja odpowiedź: ${item['yourAnswer']})',
                              style: TextStyle(fontSize: 18)),
                        )),
                  ],
                )
              else
                Text('Brawo! Wszystko poprawnie!',
                    style: TextStyle(fontSize: 22, color: Colors.green)),
              SizedBox(height: 40),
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
      ),
    );
  }
}
