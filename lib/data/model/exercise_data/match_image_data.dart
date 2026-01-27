// lib/models/exercise_data/match_image_data.dart
class ImagePair {
  final String id;
  final String word;
  final String imageUrl;

  ImagePair({
    required this.id,
    required this.word,
    required this.imageUrl,
  });

  factory ImagePair.fromJson(Map<String, dynamic> json) => ImagePair(
    id: json['id'],
    word: json['word'],
    imageUrl: json['image_url'],
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'word': word,
    'image_url': imageUrl,
  };
}

class MatchImageData {
  final List<ImagePair> pairs;

  MatchImageData({required this.pairs});

  factory MatchImageData.fromJson(Map<String, dynamic> json) => MatchImageData(
    pairs: (json['pairs'] as List).map((e) => ImagePair.fromJson(e)).toList(),
  );

  Map<String, dynamic> toJson() => {
    'pairs': pairs.map((e) => e.toJson()).toList(),
  };
}
