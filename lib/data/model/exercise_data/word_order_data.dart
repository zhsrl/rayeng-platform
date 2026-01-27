// lib/models/exercise_data/word_order_data.dart
class WordItem {
  final String id;
  final String text;
  final int correctOrder;

  WordItem({
    required this.id,
    required this.text,
    required this.correctOrder,
  });

  factory WordItem.fromJson(Map<String, dynamic> json) => WordItem(
    id: json['id'],
    text: json['text'],
    correctOrder: json['correct_order'],
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'text': text,
    'correct_order': correctOrder,
  };
}

class WordOrderData {
  final List<WordItem> words;
  final String? sentence;

  WordOrderData({
    required this.words,
    this.sentence,
  });

  factory WordOrderData.fromJson(Map<String, dynamic> json) => WordOrderData(
    words: (json['words'] as List).map((e) => WordItem.fromJson(e)).toList(),
    sentence: json['sentence'],
  );

  Map<String, dynamic> toJson() => {
    'words': words.map((e) => e.toJson()).toList(),
    if (sentence != null) 'sentence': sentence,
  };
}
