import 'dart:convert';

class Question {
  final String text;
  final List<String> options;
  final int correctIndex;
  late final List<String> shuffledOptions;
  late final int shuffledCorrectIndex;

  Question({
    required this.text,
    required this.options,
    required this.correctIndex,
  }) {
    // خلط الخيارات وتحديد المؤشر الجديد للإجابة الصحيحة
    shuffledOptions = List.from(options);
    shuffledOptions.shuffle();
    shuffledCorrectIndex = shuffledOptions.indexOf(options[correctIndex]);
  }

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      text: json['text'],
      options: List<String>.from(jsonDecode(json['options'])), // تحويل البيانات من String إلى List<String>
      correctIndex: int.parse(json['correctIndex']), // تحويل correctIndex من String إلى int
    );
  }
}
