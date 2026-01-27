// lib/models/exercise_data/quiz_data.dart
class QuizOption {
  final String text;
  final bool isCorrect;

  QuizOption({
    required this.text,
    required this.isCorrect,
  });

  factory QuizOption.fromJson(Map<String, dynamic> json) => QuizOption(
    text: json['text'],
    isCorrect: json['is_correct'],
  );

  Map<String, dynamic> toJson() => {
    'text': text,
    'is_correct': isCorrect,
  };
}

class QuizData {
  final String question;
  final List<QuizOption> options;
  final String? explanation;

  QuizData({
    required this.question,
    required this.options,
    this.explanation,
  });

  factory QuizData.fromJson(Map<String, dynamic> json) => QuizData(
    question: json['question'],
    options: (json['options'] as List)
        .map((e) => QuizOption.fromJson(e))
        .toList(),
    explanation: json['explanation'],
  );

  Map<String, dynamic> toJson() => {
    'question': question,
    'options': options.map((e) => e.toJson()).toList(),
    if (explanation != null) 'explanation': explanation,
  };
}
