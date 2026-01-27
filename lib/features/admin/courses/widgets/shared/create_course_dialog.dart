// lib/features/admin/courses/widgets/shared/create_course_dialog.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rayenglish/data/controller/course_controller.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../../../core/utils/responsive_helper.dart';
import '../../../../../widgets/ray_button.dart';
import '../../../../../widgets/ray_textfield.dart';
import '../../../../../data/providers/course_provider.dart';

extension BuildContextTheme on BuildContext {
  AppPalette get palette => Theme.of(this).extension<AppPalette>()!;
}

class CreateCourseDialog extends ConsumerStatefulWidget {
  const CreateCourseDialog({super.key});

  @override
  ConsumerState<CreateCourseDialog> createState() => _CreateCourseDialogState();
}

class _CreateCourseDialogState extends ConsumerState<CreateCourseDialog> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  bool _isCreating = false;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _createCourse() async {
    if (_titleController.text.isEmpty || _descriptionController.text.isEmpty) {
      return;
    }

    setState(() => _isCreating = true);

    try {
      final courseController = ref.read(courseControllerProvider.notifier);
      await courseController.createCourse(
        _titleController.text,
        _descriptionController.text,
      );
      ref.invalidate(courseControllerProvider);
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Ошибка: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isCreating = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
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
            'Новый курс',
            style: TextStyle(
              color: palette.text,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
      content: SizedBox(
        width: context.responsive(
          mobile: MediaQuery.of(context).size.width * 0.9,
          desktop: 500.0,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 200,
                    height: 200,
                    decoration: BoxDecoration(
                      color: palette.primary,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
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
                  const SizedBox(width: 16), // Отступ между картинкой и полями
                  Expanded(
                    // FIX: Ограничиваем высоту Column, чтобы работали Expanded/Spacer внутри
                    child: SizedBox(
                      height: 200,
                      child: Column(
                        // Используем spaceBetween или Expanded, теперь это безопасно
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          // Лучше убрать Expanded с полей ввода, если они не multiline
                          // и использовать просто виджеты, но если нужно растянуть:
                          RayTextField(
                            controller: _titleController,
                            hintText: 'Введите название',
                            title: 'Название курса',
                          ),

                          RayTextField(
                            controller: _descriptionController,
                            title: 'Описание курса',
                            hintText: 'Введите описание',
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),
              RayButton(
                onPressed: _isCreating ? null : _createCourse,
                text: _isCreating ? 'Создание...' : 'Создать',
              ),
              //
            ],
          ),
        ),
      ),
    );
  }
}
