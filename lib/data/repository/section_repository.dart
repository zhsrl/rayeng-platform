import 'package:rayenglish/data/model/section.dart';
import 'package:rayenglish/data/service/supabase_service.dart';

class SectionRepository {
  final _client = SupabaseService.client;

  Future<List<Section>> getSections(String lessonId) async {
    final data = await _client
        .from('sections')
        .select()
        .eq('lesson_id', lessonId)
        .order('order_index');
    return (data as List).map((e) => Section.fromJson(e)).toList();
  }

  Future<Section> createSection({
    required String lessonId,
    required String title,
    required int orderIndex,
  }) async {
    final data = await _client
        .from('sections')
        .insert({
          'lesson_id': lessonId,
          'title': title,
          'order_index': orderIndex,
        })
        .select()
        .single();
    return Section.fromJson(data);
  }

  Future<Section> updateSection({
    required String id,
    required String title,
  }) async {
    final data = await _client
        .from('sections')
        .update({
          'title': title,
        })
        .eq('id', id)
        .select()
        .single();
    return Section.fromJson(data);
  }

  Future<void> updateSectionsOrder(List<Map<String, dynamic>> updates) async {
    for (final update in updates) {
      await _client
          .from('sections')
          .update({
            'order_index': update['order_index'],
          })
          .eq('id', update['id']);
    }
  }

  Future<void> deleteSection(String id) async {
    await _client.from('sections').delete().eq('id', id);
  }
}
