// lib/models/exercise_data/fill_blanks_data.dart
class Blank {
  final int position;
  final List<String> correctAnswers;

  Blank({
    required this.position,
    required this.correctAnswers,
  });

  factory Blank.fromJson(Map<String, dynamic> json) => Blank(
    position: json['position'],
    correctAnswers: List<String>.from(json['correct_answers']),
  );

  Map<String, dynamic> toJson() => {
    'position': position,
    'correct_answers': correctAnswers,
  };
}

class FillBlanksData {
  final String text;
  final List<Blank> blanks;
  final List<String> wordBank;

  FillBlanksData({
    required this.text,
    required this.blanks,
    required this.wordBank,
  });

  factory FillBlanksData.fromJson(Map<String, dynamic> json) => FillBlanksData(
    text: json['text'],
    blanks: (json['blanks'] as List).map((e) => Blank.fromJson(e)).toList(),
    wordBank: List<String>.from(json['word_bank']),
  );

  Map<String, dynamic> toJson() => {
    'text': text,
    'blanks': blanks.map((e) => e.toJson()).toList(),
    'word_bank': wordBank,
  };
}
