import 'package:flutter/material.dart';

import '../models/quiz_model.dart';

class QuizProvider extends ChangeNotifier {
  final QuizModel quiz;

  QuizProvider(this.quiz);

  bool success = false;
  bool quizCompleted = false;

  bool quizAvailable = false;

  String? selectedAnswer;
  String? wrongAnswer;
  String? correctAnswer;

  void unlockQuiz() {
    quizAvailable = true;
    notifyListeners();
  }

  void hideQuizCard() {
    quizAvailable = false;
    notifyListeners();
  }

  void resetQuiz() {
    success = false;
    quizAvailable = false;

    selectedAnswer = null;
    wrongAnswer = null;
    correctAnswer = null;

    notifyListeners();
  }

  Future<void> submitAnswer(String answer) async {
    if (success) return;

    selectedAnswer = answer;

    if (answer == quiz.answer) {
      correctAnswer = answer;
      notifyListeners();

      await Future.delayed(const Duration(milliseconds: 600));

      success = true;
      quizCompleted = true;
      notifyListeners();
      return;
    }

    wrongAnswer = answer;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 700));

    wrongAnswer = null;
    notifyListeners();
  }
}
