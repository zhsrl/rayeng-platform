// lib/features/admin/lessons/views/tablet/lesson_detail_view_tablet.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../../../widgets/ray_textfield.dart';
import '../../../../../widgets/ray_button.dart';
import '../../../../../data/providers/section_provider.dart';
import 'package:rayenglish/features/admin/lessons/widgets/shared/reorderable_section_list.dart';

class LessonDetailViewTablet extends ConsumerStatefulWidget {
  final String lessonId;

  const LessonDetailViewTablet({super.key, required this.lessonId});

  @override
  ConsumerState<LessonDetailViewTablet> createState() =>
      _LessonDetailViewTabletState();
}

class _LessonDetailViewTabletState
    extends ConsumerState<LessonDetailViewTablet> {
  final _sectionController = TextEditingController();

  @override
  void dispose() {
    _sectionController.dispose();
    super.dispose();
  }

  void _showCreateSectionDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.background,
        title: const Text(
          'Создать секцию',
          style: TextStyle(color: Colors.white),
        ),
        content: SizedBox(
          width: 350,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RayTextField(
                controller: _sectionController,
                hintText: 'Название секции',
              ),
              const SizedBox(height: 16),
              RayButton(
                onPressed: () async {
                  if (_sectionController.text.isEmpty) return;
                  final repository = ref.read(sectionRepositoryProvider);
                  final sections = await ref.read(
                    sectionsProvider(widget.lessonId).future,
                  );
                  await repository.createSection(
                    lessonId: widget.lessonId,
                    title: _sectionController.text,
                    orderIndex: sections.length,
                  );
                  ref.invalidate(sectionsProvider(widget.lessonId));
                  if (mounted) {
                    Navigator.pop(context);
                    _sectionController.clear();
                  }
                },
                text: 'Создать',
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final sectionsAsync = ref.watch(sectionsProvider(widget.lessonId));

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.background,
        title: const Text(
          'Урок',
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _showCreateSectionDialog,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Секции',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: sectionsAsync.when(
                data: (sections) => sections.isEmpty
                    ? const Center(
                        child: Text(
                          'Нет секций',
                          style: TextStyle(color: Colors.white),
                        ),
                      )
                    : ReorderableSectionList(
                        sections: sections,
                        lessonId: widget.lessonId,
                        onSectionTap: (sectionId) {
                          context.push('/sections/$sectionId');
                        },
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
