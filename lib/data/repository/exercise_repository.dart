import 'package:rayenglish/data/model/exercise_type.dart';
import 'package:rayenglish/data/service/supabase_service.dart';

class ExerciseRepository {
  final _client = SupabaseService.client;

  Future<List<Exercise>> getExercises(String sectionId) async {
    final data = await _client
        .from('exercises')
        .select()
        .eq('section_id', sectionId)
        .order('order_index');
    return (data as List).map((e) => Exercise.fromJson(e)).toList();
  }

  Future<Exercise> createExercise({
    required String sectionId,
    required String type,
    required Map<String, dynamic> data,
    required int orderIndex,
  }) async {
    final response = await _client
        .from('exercises')
        .insert({
          'section_id': sectionId,
          'type': type,
          'data': data,
          'order_index': orderIndex,
        })
        .select()
        .single();
    return Exercise.fromJson(response);
  }

  Future<Exercise> updateExercise({
    required String id,
    required Map<String, dynamic> data,
  }) async {
    final response = await _client
        .from('exercises')
        .update({
          'data': data,
        })
        .eq('id', id)
        .select()
        .single();
    return Exercise.fromJson(response);
  }

  Future<void> updateExercisesOrder(List<Map<String, dynamic>> updates) async {
    for (final update in updates) {
      await _client
          .from('exercises')
          .update({
            'order_index': update['order_index'],
          })
          .eq('id', update['id']);
    }
  }

  Future<void> deleteExercise(String id) async {
    await _client.from('exercises').delete().eq('id', id);
  }
}
