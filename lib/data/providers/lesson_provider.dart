import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rayenglish/data/model/lesson.dart';
import 'package:rayenglish/data/repository/lesson_repository.dart';

final lessonRepositoryProvider = Provider((ref) => LessonRepository());

final lessonsProvider = FutureProvider.family<List<Lesson>, String>((
  ref,
  moduleId,
) async {
  final repository = ref.watch(lessonRepositoryProvider);
  return repository.getLessons(moduleId);
});
