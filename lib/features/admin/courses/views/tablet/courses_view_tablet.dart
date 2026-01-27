// lib/features/admin/courses/views/tablet/courses_view_tablet.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heroicons/heroicons.dart';
import 'package:rayenglish/features/admin/courses/widgets/shared/create_course_dialog.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../../../widgets/ray_textfield.dart';
import '../../../../../data/providers/course_provider.dart';
import '../../widgets/shared/course_card.dart';

class CoursesViewTablet extends ConsumerWidget {
  const CoursesViewTablet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final coursesAsync = ref.watch(coursesProvider);

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text('Курсы'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => showDialog(
              context: context,
              builder: (_) => const CreateCourseDialog(),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            RayTextField(
              prefixIcon: const HeroIcon(HeroIcons.magnifyingGlass),
              hintText: 'Поиск курсов',
            ),
            const SizedBox(height: 16),
            Expanded(
              child: coursesAsync.when(
                data: (courses) => courses.isEmpty
                    ? const Center(
                        child: Text(
                          'Нет курсов',
                          style: TextStyle(color: Colors.white),
                        ),
                      )
                    : GridView.builder(
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 16,
                              mainAxisSpacing: 16,
                              childAspectRatio: 1.5,
                            ),
                        itemCount: courses.length,
                        itemBuilder: (context, index) {
                          return CourseCard(course: courses[index]);
                        },
                      ),
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, _) => Center(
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
