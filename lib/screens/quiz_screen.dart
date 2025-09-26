import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/quiz.provider.dart';
import 'result_screen.dart';
import '../widgets/answer_button.dart';

class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<QuizProvider>(
      builder: (context, quiz, _) {
        final question = quiz.currentQuestion;
        return Scaffold(
          appBar: AppBar(
            title: Text('Pytanie ${quiz.currentQuestionIndex + 1} / 20'),
          ),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  question['question'],
                  style: TextStyle(fontSize: 28),
                ),
                SizedBox(height: 20),
                ...question['options'].map<Widget>((option) {
                  return AnswerButton(
                    answer: option,
                    onTap: () {
                      quiz.answerQuestion(option);
                      if (quiz.currentQuestionIndex == 19) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (_) => ResultScreen()),
                        );
                      }
                    },
                  );
                }).toList(),
              ],
            ),
          ),
        );
      },
    );
  }
}
