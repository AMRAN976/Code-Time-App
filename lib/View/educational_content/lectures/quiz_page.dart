import 'package:flutter/material.dart';
import 'package:flutter_application_4/View/educational_content/lectures/result_page.dart';

import 'package:flutter_application_4/bloc/Quiz/Quiz_cubit.dart';
import 'package:flutter_application_4/bloc/Quiz/Quiz_state.dart';
import 'package:flutter_application_4/main.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class QuizPage extends StatelessWidget {
  const QuizPage({super.key});

  @override
  Widget build(BuildContext context) {
    print(boxData!.get("LessonID"));
    return BlocProvider(
        create: (_) => QuizCubit()..loadQuestions(boxData!.get("LessonID")),
        child: Scaffold(
          appBar: AppBar(
            title: const Text(
              "اختبر نفسك",
              style: TextStyle(
              fontFamily: 'Lyon Arabic Display',
              color: Colors.blue,
              fontSize: 18,
            ),
            ),
            centerTitle: true,
            backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
            elevation: 0,
            automaticallyImplyLeading: false,
          ),
          body: BlocConsumer<QuizCubit, QuizState>(
            listener: (context, state) {
              if (state is QuizCompleted) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ResultPage(
                      correctAnswers: state.correctAnswers,
                      totalQuestions: state.totalQuestions,
                    ),
                  ),
                );
              }
            },
            builder: (context, state) {
              if (state is QuizLoading) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is QuizError) {
                return Center(child: Text(state.error));
              } else if (state is QuizLoaded) {
                final question = state.questions[state.currentQuestionIndex];

                final shuffledOptions =
                    question.shuffledOptions; // الخيارات المخلوطة
                final correctIndex =
                    question.shuffledCorrectIndex; // المؤشر الصحيح المخلوط
                    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
                return Column(
                  children: [
                    Container(
                        height: 0.4,
                        color: isDarkMode
                            ? const Color.fromARGB(78, 255, 255, 255)
                            : const Color.fromARGB(80, 33, 149, 243),
                      ),
                    Expanded(
                      child: Container(
                        color: Theme.of(context).scaffoldBackgroundColor,
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            
                            const SizedBox(height: 5,),
                            LinearProgressIndicator(
                              value: (state.currentQuestionIndex) /
                                  state.questions.length,
                              backgroundColor: const Color.fromRGBO(226, 238, 252, 1),
                              color: Colors.blue,
                              minHeight: 10,
                            ),
                            const SizedBox(height: 20),
                            Align(
                              alignment: Alignment.centerRight,
                              child: Text(
                                question.text,
                                style: const TextStyle(
                                  color: Colors.blue,
                                  fontSize: 15,
                                  fontFamily: 'Lyon Arabic Display',
                                  fontWeight: FontWeight.w900,
                                ),
                                textAlign: TextAlign.right,
                              ),
                            ),
                            const SizedBox(height: 20),
                            ...shuffledOptions.asMap().entries.map((entry) {
                              final index = entry.key;
                              final option = entry.value;
                    
                              final isSelected = state.selectedOptionIndex == index;
                              final isCorrect = correctIndex == index;
                    
                              Color optionColor = Theme.of(context).cardColor;
                    
                              if (state.answered) {
                                if (isSelected) {
                                  optionColor = isCorrect ? Colors.green : Colors.red;
                                } else if (isCorrect) {
                                  optionColor = Colors.green;
                                }
                              }
                    
                              return Container(
                                margin: const EdgeInsets.symmetric(vertical: 8.0),
                                decoration: BoxDecoration(
                                  color: optionColor,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: ElevatedButton(
                                  onPressed: () =>
                                      context.read<QuizCubit>().selectOption(index),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: optionColor,
                                    padding:
                                        const EdgeInsets.symmetric(vertical: 20.0),
                                    textStyle: const TextStyle(
                                      fontSize: 18,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                  ),
                                  child: Text(
                                    option,
                                    style:  Theme.of(context).textTheme.bodyLarge,
                                  ),
                                ),
                              );
                            }).toList(),
                            const Spacer(),
                            SizedBox(
                              height: 55,
                              width: 300,
                              child: ElevatedButton(
                                style: ButtonStyle(
                                  backgroundColor: MaterialStateProperty.all(
                                      const Color.fromRGBO(48, 128, 217, 1)),
                                ),
                                onPressed: () =>
                                    context.read<QuizCubit>().nextQuestion(),
                                child: const Center(
                                  child: Text(
                                    'التالي',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontFamily: 'Lyon Arabic Display',
                                      color: Colors.white,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              } else {
                return const Center(child: Text('Something went wrong.'));
              }
            },
          ),
        ));
  }
}
