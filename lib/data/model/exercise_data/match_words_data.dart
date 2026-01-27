// lib/models/exercise_data/match_words_data.dart
class WordPair {
  final String id;
  final String leftWord;
  final String rightWord;

  WordPair({
    required this.id,
    required this.leftWord,
    required this.rightWord,
  });

  factory WordPair.fromJson(Map<String, dynamic> json) => WordPair(
    id: json['id'],
    leftWord: json['left_word'],
    rightWord: json['right_word'],
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'left_word': leftWord,
    'right_word': rightWord,
  };
}

class MatchWordsData {
  final List<WordPair> pairs;

  MatchWordsData({required this.pairs});

  factory MatchWordsData.fromJson(Map<String, dynamic> json) => MatchWordsData(
    pairs: (json['pairs'] as List).map((e) => WordPair.fromJson(e)).toList(),
  );

  Map<String, dynamic> toJson() => {
    'pairs': pairs.map((e) => e.toJson()).toList(),
  };
}
