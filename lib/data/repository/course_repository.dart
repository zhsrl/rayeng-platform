import 'dart:math';

import 'package:rayenglish/data/model/course.dart';
import 'package:rayenglish/data/service/supabase_service.dart';

class CourseRepository {
  final _client = SupabaseService.client;

  Future<List<Course>> getCourses() async {
    final data = await _client
        .from('courses')
        .select()
        .order('created_at', ascending: false);
    return (data as List).map((e) => Course.fromJson(e)).toList();
  }

  Future<Course> getCourse(String id) async {
    final data = await _client.from('courses').select().eq('id', id).single();
    return Course.fromJson(data);
  }

  Future<Course> createCourse({
    required String title,
    required String description,
  }) async {
    final data = await _client
        .from('courses')
        .insert({
          'title': title,
          'description': description,
          'cover': '',
        })
        .select()
        .single();
    return Course.fromJson(data);
  }

  Future<Course?> updateCourse({required Map<String, dynamic> data}) async {
    if (data.isEmpty) return null;

    final response = await _client
        .from('courses')
        .update(data)
        .eq('id', data['id'])
        .select()
        .single();
    return Course.fromJson(response);
  }

  Future<void> deleteCourse(String id) async {
    await _client.from('courses').delete().eq('id', id);
  }
}
