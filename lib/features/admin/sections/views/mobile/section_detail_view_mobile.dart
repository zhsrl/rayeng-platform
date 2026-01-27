// lib/features/admin/sections/views/mobile/section_detail_view_mobile.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:rayenglish/data/model/exercise_type.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../../../data/providers/exercise_provider.dart';
import '../../widgets/shared/reorderable_exercise_list.dart';

class SectionDetailViewMobile extends ConsumerWidget {
  final String sectionId;

  const SectionDetailViewMobile({super.key, required this.sectionId});

  void _showExerciseTypeDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.background,
        title: const Text(
          'Выберите тип упражнения',
          style: TextStyle(color: Colors.white),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: ExerciseType.values.map((type) {
            String title;
            switch (type) {
              case ExerciseType.video:
                title = 'Видео';
              case ExerciseType.image:
                title = 'Фото';
              case ExerciseType.quiz:
                title = 'Тест';
              case ExerciseType.fillBlanks:
                title = 'Заполнить пропуски';
              case ExerciseType.wordOrder:
                title = 'Упорядочить слова';
              case ExerciseType.matchImage:
                title = 'Совместить слова с картинками';
              case ExerciseType.matchWords:
                title = 'Совместить слова';
            }
            return ListTile(
              title: Text(title, style: const TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                // TODO: Navigate to create exercise screen with type
              },
            );
          }).toList(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final exercisesAsync = ref.watch(exercisesProvider(sectionId));

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.background,
        title: const Text(
          'Секция',
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showExerciseTypeDialog(context, ref),
        backgroundColor: AppTheme.primaryColor,
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Упражнения',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: exercisesAsync.when(
                data: (exercises) => exercises.isEmpty
                    ? const Center(
                        child: Text(
                          'Нет упражнений',
                          style: TextStyle(color: Colors.white),
                        ),
                      )
                    : ReorderableExerciseList(
                        exercises: exercises,
                        sectionId: sectionId,
                      ),
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(
                  child: Text(
                    'Ошибка: $e',
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
