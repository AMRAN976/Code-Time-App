
import 'package:flutter_application_4/model/Quiz_model.dart';

abstract class QuizState {}

class QuizInitial extends QuizState {}

class QuizLoading extends QuizState {}

class QuizLoaded extends QuizState {
  final List<Question> questions;
  final int currentQuestionIndex;
  final int correctAnswers;
  final int? selectedOptionIndex;
  final bool answered;

  QuizLoaded(this.questions, this.currentQuestionIndex, this.correctAnswers, this.selectedOptionIndex, this.answered);
}

class QuizError extends QuizState {
  final String error;

  QuizError(this.error);
}

class QuizCompleted extends QuizState {
  final int correctAnswers;
  final int totalQuestions;

  QuizCompleted(this.correctAnswers, this.totalQuestions);
}