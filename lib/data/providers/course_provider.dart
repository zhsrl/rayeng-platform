import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rayenglish/data/model/course.dart';
import 'package:rayenglish/data/repository/course_repository.dart';

final courseRepositoryProvider = Provider((ref) => CourseRepository());

final coursesProvider = FutureProvider<List<Course>>((ref) async {
  final repository = ref.watch(courseRepositoryProvider);
  return repository.getCourses();
});

final courseProvider = FutureProvider.family<Course, String>((ref, id) async {
  final repository = ref.watch(courseRepositoryProvider);
  return repository.getCourse(id);
});
