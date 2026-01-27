class Module {
  final String id;
  final String courseId;
  final String title;
  final int orderIndex;
  final DateTime createdAt;

  Module({
    required this.id,
    required this.courseId,
    required this.title,
    required this.orderIndex,
    required this.createdAt,
  });

  factory Module.fromJson(Map<String, dynamic> json) => Module(
    id: json['id'],
    courseId: json['course_id'],
    title: json['title'],
    orderIndex: json['order_index'],
    createdAt: DateTime.parse(json['created_at']),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'course_id': courseId,
    'title': title,
    'order_index': orderIndex,
    'created_at': createdAt.toIso8601String(),
  };
}
