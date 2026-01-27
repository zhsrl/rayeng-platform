// lib/features/admin/courses/views/desktop/courses_view_desktop.dart (ПОЛНАЯ ВЕРСИЯ)
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:rayenglish/data/controller/course_controller.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../../../data/providers/course_provider.dart';
import '../../widgets/shared/course_card.dart';
import '../../widgets/shared/create_course_dialog.dart';

class CoursesViewDesktop extends ConsumerWidget {
  const CoursesViewDesktop({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final coursesAsync = ref.watch(courseControllerProvider);

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: FloatingActionButton.large(
        onPressed: () => showDialog(
          context: context,
          builder: (_) => const CreateCourseDialog(),
        ),
        backgroundColor: AppTheme.primaryColor,
        child: const Icon(Icons.add),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Все курсы',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 32,
              ),
            ),

            const SizedBox(height: 24),
            coursesAsync.when(
              data: (courses) => courses.isEmpty
                  ? const Center(
                      child: Padding(
                        padding: EdgeInsets.all(48.0),
                        child: Text(
                          'Нет курсов',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                          ),
                        ),
                      ),
                    )
                  : GridView.builder(
                      itemCount: courses.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10,
                        mainAxisExtent: 320,
                      ),
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        return CourseCard(course: courses[index]);
                      },
                    ),
              loading: () => Center(
                child: Padding(
                  padding: EdgeInsets.all(48.0),
                  child: LoadingAnimationWidget.fourRotatingDots(
                    color: Colors.white,
                    size: 34,
                  ),
                ),
              ),
              error: (error, _) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(48.0),
                  child: Text(
                    'Ошибка: $error',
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
