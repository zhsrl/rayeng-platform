// lib/features/admin/modules/widgets/shared/reorderable_lesson_list.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heroicons/heroicons.dart';
import 'package:rayenglish/data/model/lesson.dart';
import 'package:rayenglish/features/home/desktop/home_page_desktop.dart';
import '../../../../../core/theme/app_theme.dart';

import '../../../../../data/providers/lesson_provider.dart';

class ReorderableLessonList extends ConsumerStatefulWidget {
  final List<Lesson> lessons;
  final String moduleId;
  final Function(String lessonId) onLessonTap;

  const ReorderableLessonList({
    super.key,
    required this.lessons,
    required this.moduleId,
    required this.onLessonTap,
  });

  @override
  ConsumerState<ReorderableLessonList> createState() =>
      _ReorderableLessonListState();
}

class _ReorderableLessonListState extends ConsumerState<ReorderableLessonList> {
  late List<Lesson> _lessons;

  @override
  void initState() {
    super.initState();
    _lessons = List.from(widget.lessons);
  }

  @override
  void didUpdateWidget(ReorderableLessonList oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.lessons != widget.lessons) {
      _lessons = List.from(widget.lessons);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ReorderableListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _lessons.length,
      onReorder: (oldIndex, newIndex) async {
        if (oldIndex < newIndex) newIndex -= 1;
        setState(() {
          final item = _lessons.removeAt(oldIndex);
          _lessons.insert(newIndex, item);
        });

        final updates = _lessons
            .asMap()
            .entries
            .map((e) => {'id': e.value.id, 'order_index': e.key})
            .toList();

        final repository = ref.read(lessonRepositoryProvider);
        await repository.updateLessonsOrder(updates);
        ref.invalidate(lessonsProvider(widget.moduleId));
      },
      itemBuilder: (context, index) {
        final lesson = _lessons[index];
        return InkWell(
          key: ValueKey(lesson.id),
          onTap: () => widget.onLessonTap(lesson.id!),
          child: Container(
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
                  child: Text(
                    lesson.title ?? '',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const HeroIcon(
                  HeroIcons.chevronRight,
                  color: Colors.white,
                  size: 20,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _LessonItem extends StatefulWidget {
  final Lesson lesson;
  final VoidCallback onTap;
  final int index;

  const _LessonItem({
    required Key key, // Key обязателен для ReorderableListView
    required this.lesson,
    required this.onTap,
    required this.index,
  }) : super(key: key);

  @override
  State<_LessonItem> createState() => _LessonItemState();
}

class _LessonItemState extends State<_LessonItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    // Получаем палитру через контекст внутри этого виджета
    final palette = context.palette;

    return GestureDetector(
      onTap: widget.onTap,
      child: MouseRegion(
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),

        child: Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: palette.background,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              width: 1,
              color: _isHovered
                  ? palette.primary.withAlpha(200)
                  : palette.borderColor,
            ),
          ),
          child: Row(
            children: [
              const HeroIcon(
                HeroIcons.bookOpen,
                color: Colors.white,
                size: 20,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  widget.lesson.title ?? '',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              ReorderableDragStartListener(
                index: widget.index,
                child: HeroIcon(
                  HeroIcons.bars4, // Твоя новая иконка
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
