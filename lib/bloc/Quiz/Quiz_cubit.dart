import 'dart:convert';

import 'package:flutter_application_4/Server/api_service.dart';
import 'package:flutter_application_4/bloc/Quiz/Quiz_state.dart';
import 'package:flutter_application_4/model/Quiz_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

class QuizCubit extends Cubit<QuizState> {
  QuizCubit() : super(QuizInitial());

  void loadQuestions(String lessonID) async {
    emit(QuizLoading());
    try {
      final response = await http.post(
        Uri.parse("${URL}date/quizzes_data.php"),
        body: {
          'LessonID': lessonID,
        },
      );
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);

        final questions = data.map((json) => Question.fromJson(json)).toList();

        emit(QuizLoaded(questions, 0, 0, null, false));
      } else {
        emit(QuizError('Failed to load questions.'));
      }
    } catch (e) {
      emit(QuizError(e.toString()));
    }
  }

  void selectOption(int index) {
    final state = this.state;
    if (state is QuizLoaded && !state.answered) {
      final questions = state.questions;
      final currentIndex = state.currentQuestionIndex;

      // مقارنة الإجابة الصحيحة باستخدام shuffledCorrectIndex
      final correctAnswers = state.correctAnswers +
          (questions[currentIndex].shuffledCorrectIndex == index ? 1 : 0);

      emit(QuizLoaded(questions, currentIndex, correctAnswers, index, true));
    }
  }

  void nextQuestion() {
    final state = this.state;
    if (state is QuizLoaded) {
      final questions = state.questions;
      final currentIndex = state.currentQuestionIndex + 1;

      if (currentIndex < questions.length) {
        emit(QuizLoaded(
            questions, currentIndex, state.correctAnswers, null, false));
      } else {
        emit(QuizCompleted(state.correctAnswers, questions.length));
      }
    }
  }
}
