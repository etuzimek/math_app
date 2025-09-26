import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/quiz.provider.dart';
import 'result_screen.dart';
import '../widgets/answer_button.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int? _selectedAnswer;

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
                  style: const TextStyle(fontSize: 28),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                ...question['options'].map<Widget>((option) {
                  bool? isCorrect;
                  if (_selectedAnswer != null) {
                    if (option == _selectedAnswer) {
                      isCorrect = option == question['answer'];
                    }
                  }

                  return AnswerButton(
                    answer: option,
                    isCorrect: isCorrect,
                    onTap: () async {
                      if (_selectedAnswer != null) {
                        return; // blokada wielokrotnego kliknięcia
                      }

                      setState(() {
                        _selectedAnswer = option;
                      });

                      // zapisz navigator przed await
                      final nav = Navigator.of(context);

                      await Future.delayed(const Duration(milliseconds: 300));

                      quiz.answerQuestion(option);

                      if (!mounted) {
                        return; // sprawdzenie, czy widget nadal istnieje
                      }

                      setState(() {
                        _selectedAnswer = null;
                      });

                      if (quiz.currentQuestionIndex == 19) {
                        nav.pushReplacement(
                          MaterialPageRoute(
                            builder: (_) => const ResultScreen(),
                          ),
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
