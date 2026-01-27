// lib/models/section.dart
class Section {
  final String id;
  final String lessonId;
  final String title;
  final int orderIndex;
  final DateTime createdAt;

  Section({
    required this.id,
    required this.lessonId,
    required this.title,
    required this.orderIndex,
    required this.createdAt,
  });

  factory Section.fromJson(Map<String, dynamic> json) => Section(
    id: json['id'],
    lessonId: json['lesson_id'],
    title: json['title'],
    orderIndex: json['order_index'],
    createdAt: DateTime.parse(json['created_at']),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'lesson_id': lessonId,
    'title': title,
    'order_index': orderIndex,
    'created_at': createdAt.toIso8601String(),
  };
}
