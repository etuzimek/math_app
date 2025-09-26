import 'package:flutter/material.dart';
import 'dart:math';

class QuizProvider with ChangeNotifier {
  int _score = 0;
  int _currentQuestionIndex = 0;
  late List<Map<String, dynamic>> _questions;

  QuizProvider() {
    _generateQuestions();
  }

  int get score => _score;
  int get currentQuestionIndex => _currentQuestionIndex;
  Map<String, dynamic> get currentQuestion => _questions[_currentQuestionIndex];

  void _generateQuestions() {
    _questions = [];
    Random rnd = Random();

    for (int i = 0; i < 20; i++) {
      int a = rnd.nextInt(10) + 1; // liczby od 1 do 10
      int b = rnd.nextInt(10) + 1;
      _questions.add({
        'question': '$a × $b',
        'answer': a * b,
        'options': _generateOptions(a * b),
      });
    }
  }

  List<int> _generateOptions(int correctAnswer) {
    Random rnd = Random();
    List<int> options = [correctAnswer];
    while (options.length < 4) {
      int option = rnd.nextInt(100) + 1;
      if (!options.contains(option)) options.add(option);
    }
    options.shuffle();
    return options;
  }

  void answerQuestion(int answer) {
    if (answer == currentQuestion['answer']) _score++;
    if (_currentQuestionIndex < _questions.length - 1) {
      _currentQuestionIndex++;
      notifyListeners();
    }
  }

  void resetQuiz() {
    _score = 0;
    _currentQuestionIndex = 0;
    _generateQuestions();
    notifyListeners();
  }
}
