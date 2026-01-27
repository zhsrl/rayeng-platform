// lib/models/exercise_data/video_data.dart
class VideoData {
  final String url;
  final String? title;
  final int? duration;

  VideoData({
    required this.url,
    this.title,
    this.duration,
  });

  factory VideoData.fromJson(Map<String, dynamic> json) => VideoData(
    url: json['url'],
    title: json['title'],
    duration: json['duration'],
  );

  Map<String, dynamic> toJson() => {
    'url': url,
    if (title != null) 'title': title,
    if (duration != null) 'duration': duration,
  };
}
