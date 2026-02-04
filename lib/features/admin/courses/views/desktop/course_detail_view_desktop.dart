import 'package:cached_network_image/cached_network_image.dart';
import 'package:dashed_border/dashed_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heroicons/heroicons.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:rayenglish/core/utils/responsive_helper.dart';
import 'package:rayenglish/data/providers/lesson_provider.dart';

import 'package:rayenglish/features/admin/courses/widgets/shared/course_settings_dialog.dart';
import 'package:rayenglish/features/admin/courses/widgets/shared/module_card.dart';
import 'package:rayenglish/features/admin/courses/widgets/shared/reorderable_module_list.dart';
import 'package:rayenglish/features/home/desktop/home_page_desktop.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../../../widgets/ray_textfield.dart';
import '../../../../../widgets/ray_button.dart';
import '../../../../../data/providers/course_provider.dart';
import '../../../../../data/providers/module_provider.dart';

class CourseDetailViewDesktop extends ConsumerStatefulWidget {
  final String courseId;

  const CourseDetailViewDesktop({super.key, required this.courseId});

  @override
  ConsumerState<CourseDetailViewDesktop> createState() =>
      _CourseDetailViewDesktopState();
}

class _CourseDetailViewDesktopState
    extends ConsumerState<CourseDetailViewDesktop> {
  final _moduleController = TextEditingController();

  final _lessonTitleController = TextEditingController();

  @override
  void dispose() {
    _moduleController.dispose();
    _lessonTitleController.dispose();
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
          width: 400,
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
                  if (context.mounted) {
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

  void _showCreateLessonDialog(String moduleId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.background,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Создать модуль',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),
            ),
            ListenableBuilder(
              listenable: _lessonTitleController,
              builder: (context, child) {
                return Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: AppTheme.primaryColor,
                  ),
                  child: Center(
                    child: Text(
                      _lessonTitleController.text.isNotEmpty
                          ? _lessonTitleController.text[0].toUpperCase()
                          : '',
                      style: TextStyle(
                        color: AppTheme.primaryColorInner,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
        content: SizedBox(
          width: 400,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RayTextField(
                controller: _lessonTitleController,
                onChanged: (value) {
                  setState(() {});
                },
                hintText: 'Название урока',
              ),

              SizedBox(
                width: context.screenWidth,
                child: RayButton(
                  onPressed: () async {
                    if (_lessonTitleController.text.isEmpty) return;
                    final repository = ref.read(lessonRepositoryProvider);
                    final modules = await ref.read(
                      lessonsProvider(moduleId).future,
                    );
                    await repository.createLesson(
                      moduleId: moduleId,
                      title: _lessonTitleController.text,
                      orderIndex: modules.length,
                    );
                    ref.invalidate(lessonsProvider(moduleId));
                    if (context.mounted) {
                      Navigator.pop(context);
                      _lessonTitleController.clear();
                    }
                  },
                  text: 'Создать',
                ),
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

    final palette = context.palette;
    return Scaffold(
      backgroundColor: Colors.transparent,

      body: SingleChildScrollView(
        child: courseAsync.when(
          data: (course) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        height: 100,
                        width: 100,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: course.cover.isNotEmpty
                              ? Colors.transparent
                              : AppTheme.primaryColor,
                        ),
                        clipBehavior: Clip.hardEdge,
                        child: course.cover.isNotEmpty
                            ? CachedNetworkImage(
                                imageUrl: course.cover,
                                fit: BoxFit.cover,
                              )
                            : Center(
                                child: Text(
                                  course.title[0],
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: AppTheme.primaryColorInner,
                                    fontSize: 40,
                                  ),
                                ),
                              ),
                      ),
                      const SizedBox(width: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            course.title,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            course.description,
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.7),
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: 45,
                        child: OutlinedButton.icon(
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (context) => CourseSettingsDialog(
                                course: course,
                              ),
                            );
                          },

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
                'Содержание курса',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              modulesAsync.when(
                data: (modules) => modules.isEmpty
                    ? Center(
                        child: InkWell(
                          onTap: _showCreateModuleDialog,
                          borderRadius: BorderRadius.circular(20),

                          child: Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: Colors.transparent,
                              borderRadius: BorderRadius.circular(20),
                              border: DashedBorder(
                                color: palette.borderColor,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                'Добавить новый модуль',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        ),
                      )
                    : Column(
                        children: [
                          ListView.builder(
                            itemCount: modules.length,
                            shrinkWrap: true,
                            reverse: true,
                            itemBuilder: (context, index) {
                              final module = modules[index];
                              final lessonsAsync = ref.watch(
                                lessonsProvider(module.id),
                              );
                              return lessonsAsync.when(
                                data: (lessons) {
                                  return ModuleCard(
                                    order: index + 1,
                                    module: module,
                                    lessons: lessons,
                                    onLessonCreateTap: () =>
                                        _showCreateLessonDialog(module.id),

                                    courseId: widget.courseId,
                                    onModuleTap: (moduleId) {
                                      context.push('/modules/$moduleId');
                                    },
                                  );
                                },
                                error: (er, st) {
                                  return Center(
                                    child: Text(
                                      'Ошибка при загрузке уроков: $er',
                                    ),
                                  );
                                },
                                loading: () {
                                  return SizedBox.shrink();
                                },
                              );
                            },
                          ),
                          InkWell(
                            onTap: _showCreateModuleDialog,
                            borderRadius: BorderRadius.circular(20),

                            child: Container(
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                color: Colors.transparent,
                                borderRadius: BorderRadius.circular(20),
                                border: DashedBorder(
                                  color: palette.borderColor,
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  'Добавить новый модуль',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                loading: () => Center(
                  child: LoadingAnimationWidget.fourRotatingDots(
                    color: Colors.white,
                    size: 34,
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
          loading: () => Center(
            child: LoadingAnimationWidget.fourRotatingDots(
              color: Colors.white,
              size: 34,
            ),
          ),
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
