import 'package:rayenglish/data/model/lesson.dart';
import 'package:rayenglish/data/service/supabase_service.dart';

class LessonRepository {
  final _client = SupabaseService.client;

  Future<List<Lesson>> getLessons(String moduleId) async {
    final data = await _client
        .from('lessons')
        .select()
        .eq('module_id', moduleId)
        .order('order_index');
    return (data as List).map((e) => Lesson.fromJson(e)).toList();
  }

  Future<Lesson> createLesson({
    required String moduleId,
    required String title,
    required int orderIndex,
  }) async {
    final data = await _client
        .from('lessons')
        .insert({
          'module_id': moduleId,
          'title': title,
          'order_index': orderIndex,
        })
        .select()
        .single();
    return Lesson.fromJson(data);
  }

  Future<Lesson> updateLesson({
    required String id,
    required String title,
  }) async {
    final data = await _client
        .from('lessons')
        .update({
          'title': title,
        })
        .eq('id', id)
        .select()
        .single();
    return Lesson.fromJson(data);
  }

  Future<void> updateLessonsOrder(List<Map<String, dynamic>> updates) async {
    for (final update in updates) {
      await _client
          .from('lessons')
          .update({
            'order_index': update['order_index'],
          })
          .eq('id', update['id']);
    }
  }

  Future<void> deleteLesson(String id) async {
    await _client.from('lessons').delete().eq('id', id);
  }
}
