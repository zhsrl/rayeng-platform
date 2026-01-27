import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rayenglish/data/model/section.dart';
import 'package:rayenglish/data/repository/section_repository.dart';

final sectionRepositoryProvider = Provider((ref) => SectionRepository());

final sectionsProvider = FutureProvider.family<List<Section>, String>((
  ref,
  lessonId,
) async {
  final repository = ref.watch(sectionRepositoryProvider);
  return repository.getSections(lessonId);
});
