// lib/features/admin/sections/widgets/shared/reorderable_exercise_list.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heroicons/heroicons.dart';
import 'package:rayenglish/data/model/exercise_type.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../../../data/providers/exercise_provider.dart';

class ReorderableExerciseList extends ConsumerStatefulWidget {
  final List<Exercise> exercises;
  final String sectionId;

  const ReorderableExerciseList({
    super.key,
    required this.exercises,
    required this.sectionId,
  });

  @override
  ConsumerState<ReorderableExerciseList> createState() =>
      _ReorderableExerciseListState();
}

class _ReorderableExerciseListState
    extends ConsumerState<ReorderableExerciseList> {
  late List<Exercise> _exercises;

  @override
  void initState() {
    super.initState();
    _exercises = List.from(widget.exercises);
  }

  @override
  void didUpdateWidget(ReorderableExerciseList oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.exercises != widget.exercises) {
      _exercises = List.from(widget.exercises);
    }
  }

  String _getExerciseTypeName(ExerciseType type) {
    switch (type) {
      case ExerciseType.video:
        return 'Видео';
      case ExerciseType.image:
        return 'Фото';
      case ExerciseType.quiz:
        return 'Тест';
      case ExerciseType.fillBlanks:
        return 'Заполнить пропуски';
      case ExerciseType.wordOrder:
        return 'Упорядочить слова';
      case ExerciseType.matchImage:
        return 'Совместить слова с картинками';
      case ExerciseType.matchWords:
        return 'Совместить слова';
    }
  }

  @override
  Widget build(BuildContext context) {
    return ReorderableListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _exercises.length,
      onReorder: (oldIndex, newIndex) async {
        if (oldIndex < newIndex) newIndex -= 1;
        setState(() {
          final item = _exercises.removeAt(oldIndex);
          _exercises.insert(newIndex, item);
        });

        final updates = _exercises
            .asMap()
            .entries
            .map((e) => {'id': e.value.id, 'order_index': e.key})
            .toList();

        final repository = ref.read(exerciseRepositoryProvider);
        await repository.updateExercisesOrder(updates);
        ref.invalidate(exercisesProvider(widget.sectionId));
      },
      itemBuilder: (context, index) {
        final exercise = _exercises[index];
        return Container(
          key: ValueKey(exercise.id),
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppTheme.background,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(width: 1, color: AppTheme.borderColor),
          ),
          child: Row(
            children: [
              const HeroIcon(
                HeroIcons.bars3,
                color: Colors.white,
                size: 20,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _getExerciseTypeName(exercise.type),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Упражнение ${index + 1}',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.6),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const HeroIcon(
                  HeroIcons.pencil,
                  color: Colors.white,
                  size: 20,
                ),
                onPressed: () {
                  // TODO: Navigate to edit exercise
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
