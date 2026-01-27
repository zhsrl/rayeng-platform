import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rayenglish/data/model/module.dart';
import 'package:rayenglish/data/repository/module_repository.dart';

final moduleRepositoryProvider = Provider((ref) => ModuleRepository());

final modulesProvider = FutureProvider.family<List<Module>, String>((
  ref,
  courseId,
) async {
  final repository = ref.watch(moduleRepositoryProvider);
  return repository.getModules(courseId);
});

final singleModuleProvider = FutureProvider.family<Module, String>((
  ref,
  moduleId,
) async {
  final repository = ref.watch(moduleRepositoryProvider);
  return repository.getModule(moduleId);
});
