enum ExerciseType {
  video,
  image,
  quiz,
  fillBlanks,
  wordOrder,
  matchImage,
  matchWords;

  String toJson() => name;

  static ExerciseType fromJson(String json) =>
      ExerciseType.values.firstWhere((e) => e.name == json);
}

class Exercise {
  final String id;
  final String sectionId;
  final ExerciseType type;
  final Map<String, dynamic> data;
  final int orderIndex;
  final DateTime createdAt;

  Exercise({
    required this.id,
    required this.sectionId,
    required this.type,
    required this.data,
    required this.orderIndex,
    required this.createdAt,
  });

  factory Exercise.fromJson(Map<String, dynamic> json) => Exercise(
    id: json['id'],
    sectionId: json['section_id'],
    type: ExerciseType.fromJson(json['type']),
    data: json['data'] as Map<String, dynamic>,
    orderIndex: json['order_index'],
    createdAt: DateTime.parse(json['created_at']),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'section_id': sectionId,
    'type': type.toJson(),
    'data': data,
    'order_index': orderIndex,
    'created_at': createdAt.toIso8601String(),
  };
}
