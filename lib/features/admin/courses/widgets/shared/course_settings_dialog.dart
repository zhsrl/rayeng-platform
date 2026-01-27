import 'dart:typed_data';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heroicons/heroicons.dart';
import 'package:rayenglish/core/theme/app_theme.dart';
import 'package:rayenglish/core/utils/responsive_helper.dart';
import 'package:rayenglish/data/controller/course_controller.dart';
import 'package:rayenglish/data/controller/image_controller.dart';
import 'package:rayenglish/data/model/course.dart';
import 'package:rayenglish/data/providers/course_provider.dart';
import 'package:rayenglish/features/home/desktop/home_page_desktop.dart';
import 'package:rayenglish/widgets/ray_button.dart';
import 'package:rayenglish/widgets/ray_textfield.dart';

class CourseSettingsDialog extends ConsumerStatefulWidget {
  const CourseSettingsDialog({
    super.key,
    required this.course,
  });

  final Course course;

  @override
  ConsumerState<CourseSettingsDialog> createState() =>
      _CourseSettingsDialogState();
}

class _CourseSettingsDialogState extends ConsumerState<CourseSettingsDialog> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  bool _changeImageIsVisible = false;

  @override
  void initState() {
    super.initState();
    _titleController.text = widget.course.title;
    _descriptionController.text = widget.course.description;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final state = ref.watch(imageControllerProvider);
    final imageController = ref.watch(imageControllerProvider.notifier);
    final courseController = ref.watch(courseControllerProvider.notifier);
    final Course course = widget.course;
    return AlertDialog(
      backgroundColor: palette.background,

      title: Row(
        children: [
          Image.asset(
            'images/page.png',
            width: 40,
          ),
          const SizedBox(
            width: 8,
          ),

          Text(
            'Настройки курса',
            style: TextStyle(
              color: palette.text,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
      content: SizedBox(
        width: 400,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,

            children: [
              MouseRegion(
                onEnter: (event) {
                  setState(() {
                    _changeImageIsVisible = true;
                  });
                },
                onExit: (event) {
                  setState(() {
                    _changeImageIsVisible = false;
                  });
                },
                child: Stack(
                  children: [
                    Container(
                      width: 200,
                      height: 200,
                      decoration: BoxDecoration(
                        color: palette.primary,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: course.cover.isNotEmpty
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: CachedNetworkImage(
                                imageUrl: course.cover,
                                fit: BoxFit.cover,
                              ),
                            )
                          : state.localImageBytes != null
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: Image.memory(
                                state.localImageBytes!,
                                fit: BoxFit.cover,
                              ),
                            )
                          : Center(
                              child: ListenableBuilder(
                                listenable: _titleController,
                                builder: (context, child) {
                                  return Text(
                                    _titleController.text.isNotEmpty
                                        ? _titleController.text[0].toUpperCase()
                                        : '',
                                    style: const TextStyle(
                                      fontSize: 60,
                                      fontWeight: FontWeight.bold,
                                      color: AppTheme.primaryColorInner,
                                    ),
                                  );
                                },
                              ),
                            ),
                    ),

                    Visibility(
                      visible: _changeImageIsVisible,
                      child: GestureDetector(
                        onTap: () {
                          imageController.pickImage();
                        },
                        child: Container(
                          width: 200,
                          height: 200,
                          decoration: BoxDecoration(
                            color: Colors.black.withAlpha(100),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                HeroIcon(
                                  HeroIcons.pencil,
                                  color: Colors.white,
                                ),
                                Text(
                                  'Изменить обложку',
                                  style: TextStyle(
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              RayTextField(
                controller: _titleController,
                maxLength: 20,
                title: 'Название курса',
                hintText: 'Напишите название',
              ),
              RayTextField(
                controller: _descriptionController,
                maxLength: 100,
                title: 'Описание',
                hintText: 'Напишите описание курса',
              ),

              SizedBox(
                width: context.screenWidth,
                child: RayButton(
                  isLoading: state.isLoading,
                  onPressed: () async {
                    debugPrint('update started');

                    String? imageUrl = course.cover;

                    if (state.localImageBytes != null) {
                      imageUrl = await imageController.uploadImage(
                        folder: 'course/${course.id}',
                      );

                      if (!context.mounted) return;
                    }

                    final Map<String, dynamic> data = {
                      'id': course.id,
                      'title': _titleController.text,
                      'description': _descriptionController.text,
                      if (imageUrl != null) 'cover': imageUrl,
                    };

                    await courseController.updateCourse(data);

                    if (!context.mounted) return;

                    ref.invalidate(courseProvider);

                    state.copyWith(
                      imageUrl: null,
                      localImageBytes: null,
                    );
                    Navigator.pop(context);
                    debugPrint('update successful');
                  },
                  text: 'Сохранить',
                ),
              ),

              SizedBox(
                width: context.screenWidth,
                child: RayButton(
                  color: Colors.transparent,
                  isLoading: false,
                  onPressed: () async {
                    await courseController.deleteCourse(widget.course);

                    if (context.mounted) {
                      Navigator.pop(context);
                      context.go('/courses');
                    }
                  },
                  text: 'Удалить курс',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
