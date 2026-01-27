import 'package:rayenglish/data/model/module.dart';
import 'package:rayenglish/data/service/supabase_service.dart';

class ModuleRepository {
  final _client = SupabaseService.client;

  Future<Module> getModule(String moduleId) async {
    final data = await _client.from('modules').select().eq('id', moduleId);

    return Module.fromJson(data.first);
  }

  Future<List<Module>> getModules(String courseId) async {
    final data = await _client
        .from('modules')
        .select()
        .eq('course_id', courseId)
        .order('order_index');
    return (data as List).map((e) => Module.fromJson(e)).toList();
  }

  Future<Module> createModule({
    required String courseId,
    required String title,
    required int orderIndex,
  }) async {
    final data = await _client
        .from('modules')
        .insert({
          'course_id': courseId,
          'title': title,
          'order_index': orderIndex,
        })
        .select()
        .single();
    return Module.fromJson(data);
  }

  Future<Module> updateModule({
    required String id,
    required String title,
  }) async {
    final data = await _client
        .from('modules')
        .update({
          'title': title,
        })
        .eq('id', id)
        .select()
        .single();
    return Module.fromJson(data);
  }

  Future<void> updateModulesOrder(List<Map<String, dynamic>> updates) async {
    for (final update in updates) {
      await _client
          .from('modules')
          .update({
            'order_index': update['order_index'],
          })
          .eq('id', update['id']);
    }
  }

  Future<void> deleteModule(String id) async {
    await _client.from('modules').delete().eq('id', id);
  }
}
