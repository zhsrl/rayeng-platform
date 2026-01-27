// lib/models/exercise_data/image_data.dart
class ImageData {
  final String url;
  final String? caption;

  ImageData({
    required this.url,
    this.caption,
  });

  factory ImageData.fromJson(Map<String, dynamic> json) => ImageData(
    url: json['url'],
    caption: json['caption'],
  );

  Map<String, dynamic> toJson() => {
    'url': url,
    if (caption != null) 'caption': caption,
  };
}
