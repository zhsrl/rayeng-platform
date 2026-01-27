class Lesson {
  final String id;
  final String moduleId;
  final String title;
  final int orderIndex;
  final DateTime createdAt;

  Lesson({
    required this.id,
    required this.moduleId,
    required this.title,
    required this.orderIndex,
    required this.createdAt,
  });

  factory Lesson.fromJson(Map<String, dynamic> json) => Lesson(
    id: json['id'],
    moduleId: json['module_id'],
    title: json['title'],
    orderIndex: json['order_index'],
    createdAt: DateTime.parse(json['created_at']),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'module_id': moduleId,
    'title': title,
    'order_index': orderIndex,
    'created_at': createdAt.toIso8601String(),
  };
}
