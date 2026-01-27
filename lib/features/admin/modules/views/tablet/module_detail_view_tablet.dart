// lib/features/admin/modules/views/tablet/module_detail_view_tablet.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../../../widgets/ray_textfield.dart';
import '../../../../../widgets/ray_button.dart';
import '../../../../../data/providers/lesson_provider.dart';
import 'package:rayenglish/features/admin/modules/widgets/shared/reorderable_lesson_list.dart';

class ModuleDetailViewTablet extends ConsumerStatefulWidget {
  final String moduleId;

  const ModuleDetailViewTablet({super.key, required this.moduleId});

  @override
  ConsumerState<ModuleDetailViewTablet> createState() =>
      _ModuleDetailViewTabletState();
}

class _ModuleDetailViewTabletState
    extends ConsumerState<ModuleDetailViewTablet> {
  final _lessonController = TextEditingController();

  @override
  void dispose() {
    _lessonController.dispose();
    super.dispose();
  }

  void _showCreateLessonDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.background,
        title: const Text(
          'Создать урок',
          style: TextStyle(color: Colors.white),
        ),
        content: SizedBox(
          width: 350,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RayTextField(
                controller: _lessonController,
                hintText: 'Название урока',
              ),
              const SizedBox(height: 16),
              RayButton(
                onPressed: () async {
                  if (_lessonController.text.isEmpty) return;
                  final repository = ref.read(lessonRepositoryProvider);
                  final lessons = await ref.read(
                    lessonsProvider(widget.moduleId).future,
                  );
                  await repository.createLesson(
                    moduleId: widget.moduleId,
                    title: _lessonController.text,
                    orderIndex: lessons.length,
                  );
                  ref.invalidate(lessonsProvider(widget.moduleId));
                  if (mounted) {
                    Navigator.pop(context);
                    _lessonController.clear();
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
    final lessonsAsync = ref.watch(lessonsProvider(widget.moduleId));

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.background,
        title: const Text(
          'Модуль',
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _showCreateLessonDialog,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Уроки',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: lessonsAsync.when(
                data: (lessons) => lessons.isEmpty
                    ? const Center(
                        child: Text(
                          'Нет уроков',
                          style: TextStyle(color: Colors.white),
                        ),
                      )
                    : ReorderableLessonList(
                        lessons: lessons,
                        moduleId: widget.moduleId,
                        onLessonTap: (lessonId) {
                          context.push('/lessons/$lessonId');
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
