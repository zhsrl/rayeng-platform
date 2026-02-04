import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rayenglish/data/model/course.dart';
import 'package:rayenglish/data/providers/course_provider.dart';
import 'package:rayenglish/data/repository/storage_repository.dart';

final courseControllerProvider =
    AsyncNotifierProvider<CourseController, List<Course>>(CourseController.new);

class CourseController extends AsyncNotifier<List<Course>> {
  @override
  FutureOr<List<Course>> build() {
    return _fetchCourses();
  }

  Future<List<Course>> _fetchCourses() async {
    final repository = ref.watch(courseRepositoryProvider);
    return await repository.getCourses();
  }

  Future<Course> fetchCourse(String courseId) async {
    final repository = ref.watch(courseRepositoryProvider);

    return await repository.getCourse(courseId);
  }

  Future<void> deleteCourse(Course course) async {
    final repository = ref.watch(courseRepositoryProvider);
    final storageRepository = ref.watch(storageRepositoryProvider);

    state = AsyncLoading();

    if (course.cover.isEmpty) {
      debugPrint('delete course: cover is null');
      state = await AsyncValue.guard(() async {
        await repository.deleteCourse(course.id);

        return _fetchCourses();
      });
    } else {
      debugPrint('delete course: cover found');

      state = await AsyncValue.guard(() async {
        await repository.deleteCourse(course.id);

        await storageRepository.deleteImage(course.cover);

        debugPrint('course doenst has image');

        return _fetchCourses();
      });
    }
  }

  Future<void> createCourse(String title, String description) async {
    final repository = ref.watch(courseRepositoryProvider);
    state = AsyncLoading();

    state = await AsyncValue.guard(() async {
      await repository.createCourse(title: title, description: description);

      return _fetchCourses();
    });
  }

  Future<void> updateCourse(Map<String, dynamic>? data) async {
    final repository = ref.watch(courseRepositoryProvider);

    if (data == null) return;
    state = AsyncLoading();

    state = await AsyncValue.guard(() async {
      await repository.updateCourse(data: data);

      return _fetchCourses();
    });
  }
}
