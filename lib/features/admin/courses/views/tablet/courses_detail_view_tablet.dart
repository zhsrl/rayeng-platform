// lib/features/admin/courses/views/tablet/course_detail_view_tablet.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../../../widgets/ray_textfield.dart';
import '../../../../../widgets/ray_button.dart';
import '../../../../../data/providers/course_provider.dart';
import '../../../../../data/providers/module_provider.dart';
import '../../widgets/shared/reorderable_module_list.dart';

class CourseDetailViewTablet extends ConsumerStatefulWidget {
  final String courseId;

  const CourseDetailViewTablet({super.key, required this.courseId});

  @override
  ConsumerState<CourseDetailViewTablet> createState() =>
      _CourseDetailViewTabletState();
}

class _CourseDetailViewTabletState
    extends ConsumerState<CourseDetailViewTablet> {
  final _moduleController = TextEditingController();

  @override
  void dispose() {
    _moduleController.dispose();
    super.dispose();
  }

  void _showCreateModuleDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.background,
        title: const Text(
          'Создать модуль',
          style: TextStyle(color: Colors.white),
        ),
        content: SizedBox(
          width: 350,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RayTextField(
                controller: _moduleController,
                hintText: 'Название модуля',
              ),
              const SizedBox(height: 16),
              RayButton(
                onPressed: () async {
                  if (_moduleController.text.isEmpty) return;
                  final repository = ref.read(moduleRepositoryProvider);
                  final modules = await ref.read(
                    modulesProvider(widget.courseId).future,
                  );
                  await repository.createModule(
                    courseId: widget.courseId,
                    title: _moduleController.text,
                    orderIndex: modules.length,
                  );
                  ref.invalidate(modulesProvider(widget.courseId));
                  if (mounted) {
                    Navigator.pop(context);
                    _moduleController.clear();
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
    final courseAsync = ref.watch(courseProvider(widget.courseId));
    final modulesAsync = ref.watch(modulesProvider(widget.courseId));

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.background,
        title: const Text(
          'Курс',
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _showCreateModuleDialog,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: courseAsync.when(
          data: (course) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                course.title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                course.description,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.7),
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 16),
              const Divider(color: AppTheme.borderColor),
              const SizedBox(height: 16),
              const Text(
                'Модули',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: modulesAsync.when(
                  data: (modules) => modules.isEmpty
                      ? const Center(
                          child: Text(
                            'Нет модулей',
                            style: TextStyle(color: Colors.white),
                          ),
                        )
                      : ReorderableModuleList(
                          modules: modules,
                          courseId: widget.courseId,
                          onModuleTap: (moduleId) {
                            context.go('/modules/$moduleId');
                          },
                        ),
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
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
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(
            child: Text(
              'Ошибка: $e',
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}
