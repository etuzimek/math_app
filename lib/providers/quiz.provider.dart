import 'package:flutter/material.dart';
import 'dart:math';

enum Difficulty { easy, medium, hard }

class QuizProvider with ChangeNotifier {
  int _score = 0;
  int _currentQuestionIndex = 0;
  late List<Map<String, dynamic>> _questions;
  Difficulty _difficulty = Difficulty.easy;
  List<Map<String, dynamic>> _wrongAnswers = []; // nowa lista

  Difficulty get difficulty => _difficulty;
  int get score => _score;
  int get currentQuestionIndex => _currentQuestionIndex;
  Map<String, dynamic> get currentQuestion => _questions[_currentQuestionIndex];
  List<Map<String, dynamic>> get wrongAnswers => _wrongAnswers; // getter

  void setDifficulty(Difficulty diff) {
    _difficulty = diff;
    resetQuiz();
    notifyListeners();
  }

  void _generateQuestions() {
    _questions = [];
    _wrongAnswers = []; // czyścimy przy nowym quizie
    Random rnd = Random();
    int maxNumber;

    switch (_difficulty) {
      case Difficulty.easy:
        maxNumber = 5;
        break;
      case Difficulty.medium:
        maxNumber = 8;
        break;
      case Difficulty.hard:
        maxNumber = 10;
        break;
    }

    for (int i = 0; i < 20; i++) {
      int a = rnd.nextInt(maxNumber + 1);
      int b = rnd.nextInt(maxNumber + 1);
      _questions.add({
        'question': '$a × $b',
        'answer': a * b,
        'options': _generateOptions(a * b, maxNumber),
      });
    }
  }

  List<int> _generateOptions(int correctAnswer, int maxNumber) {
    Random rnd = Random();
    List<int> options = [correctAnswer];
    while (options.length < 4) {
      int option = rnd.nextInt(11 * 11);
      if (!options.contains(option)) options.add(option);
    }
    options.shuffle();
    return options;
  }

  void answerQuestion(int answer) {
    if (answer == currentQuestion['answer']) {
      _score++;
    } else {
      // zapisujemy błędną odpowiedź
      _wrongAnswers.add({
        'question': currentQuestion['question'],
        'correct': currentQuestion['answer'],
        'yourAnswer': answer,
      });
    }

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
