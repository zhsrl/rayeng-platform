import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rayenglish/data/model/exercise_type.dart';
import 'package:rayenglish/data/repository/exercise_repository.dart';

final exerciseRepositoryProvider = Provider((ref) => ExerciseRepository());

final exercisesProvider = FutureProvider.family<List<Exercise>, String>((
  ref,
  sectionId,
) async {
  final repository = ref.watch(exerciseRepositoryProvider);
  return repository.getExercises(sectionId);
});
