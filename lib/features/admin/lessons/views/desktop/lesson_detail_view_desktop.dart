// lib/features/admin/lessons/views/desktop/lesson_detail_view_desktop.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../../../widgets/ray_textfield.dart';
import '../../../../../widgets/ray_button.dart';
import '../../../../../data/providers/section_provider.dart';
import 'package:rayenglish/features/admin/lessons/widgets/shared/reorderable_section_list.dart';

class LessonDetailViewDesktop extends ConsumerStatefulWidget {
  final String lessonId;

  const LessonDetailViewDesktop({super.key, required this.lessonId});

  @override
  ConsumerState<LessonDetailViewDesktop> createState() =>
      _LessonDetailViewDesktopState();
}

class _LessonDetailViewDesktopState
    extends ConsumerState<LessonDetailViewDesktop> {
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
          width: 400,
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
      floatingActionButton: FloatingActionButton(
        onPressed: _showCreateSectionDialog,
        backgroundColor: AppTheme.primaryColor,
        child: const Icon(Icons.add),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => context.pop(),
                ),
                const SizedBox(width: 8),
                const Expanded(
                  child: Text(
                    'Урок',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Divider(color: AppTheme.borderColor),
            const SizedBox(height: 24),
            const Text(
              'Секции',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            sectionsAsync.when(
              data: (sections) => sections.isEmpty
                  ? const Center(
                      child: Padding(
                        padding: EdgeInsets.all(48.0),
                        child: Text(
                          'Нет секций',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    )
                  : ReorderableSectionList(
                      sections: sections,
                      lessonId: widget.lessonId,
                      onSectionTap: (sectionId) {
                        context.push('/sections/$sectionId');
                      },
                    ),
              loading: () => const Center(
                child: Padding(
                  padding: EdgeInsets.all(48.0),
                  child: CircularProgressIndicator(),
                ),
              ),
              error: (e, _) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(48.0),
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
