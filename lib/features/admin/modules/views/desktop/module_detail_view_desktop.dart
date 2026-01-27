// lib/features/admin/modules/views/desktop/module_detail_view_desktop.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutty_heroicons/flutty_hero_icon.dart';
import 'package:flutty_heroicons/flutty_heroicons.dart';
import 'package:go_router/go_router.dart';
import 'package:rayenglish/data/providers/module_provider.dart';

import 'package:rayenglish/features/home/desktop/home_page_desktop.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../../../widgets/ray_textfield.dart';
import '../../../../../widgets/ray_button.dart';
import '../../../../../data/providers/lesson_provider.dart';
import 'package:rayenglish/features/admin/modules/widgets/shared/reorderable_lesson_list.dart';

class ModuleDetailViewDesktop extends ConsumerStatefulWidget {
  final String moduleId;

  const ModuleDetailViewDesktop({
    super.key,
    required this.moduleId,
  });

  @override
  ConsumerState<ModuleDetailViewDesktop> createState() =>
      _ModuleDetailViewDesktopState();
}

class _ModuleDetailViewDesktopState
    extends ConsumerState<ModuleDetailViewDesktop> {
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
          width: 400,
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
                  if (context.mounted) {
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
    final moduleAsync = ref.watch(singleModuleProvider(widget.moduleId));
    final palette = context.palette;
    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: FloatingActionButton(
        onPressed: _showCreateLessonDialog,
        backgroundColor: AppTheme.primaryColor,
        child: const Icon(Icons.add),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                moduleAsync.when(
                  data: (module) {
                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Badge(
                          label: Text('${module.orderIndex + 1}-модуль'),
                          backgroundColor: palette.primary,
                          textColor: Colors.white,
                          padding: EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                        ),
                        SizedBox(
                          width: 400,

                          child: Text(
                            module.title,

                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                  error: (er, st) => SizedBox.shrink(),
                  loading: () => SizedBox.shrink(),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 45,
                      child: OutlinedButton.icon(
                        onPressed: () {},

                        label: HeroIcon(HeroIcons.pencil),
                      ),
                    ),
                    const SizedBox(
                      width: 8,
                    ),
                    RayButton(
                      onPressed: () {
                        context.pop();
                      },
                      margin: EdgeInsets.zero,
                      text: 'Назад',
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Divider(color: AppTheme.borderColor),
            const SizedBox(height: 24),
            const Text(
              'Уроки',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            lessonsAsync.when(
              data: (lessons) => lessons.isEmpty
                  ? const Center(
                      child: Padding(
                        padding: EdgeInsets.all(48.0),
                        child: Text(
                          'Нет уроков',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    )
                  : ReorderableLessonList(
                      lessons: lessons,
                      moduleId: widget.moduleId,
                      onLessonTap: (lessonId) {
                        context.push('/lessons/$lessonId');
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
