import 'package:flutter/material.dart';
import 'package:rayenglish/features/admin/lessons/views/desktop/lesson_editor_view_desktop.dart';
import 'package:rayenglish/widgets/responsive_layout.dart';

class LessonEditorScreen extends StatelessWidget {
  const LessonEditorScreen({
    super.key,
    required this.lessonId,
  });

  final String? lessonId;

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      desktop: LessonEditorViewDesktop(
        lessonId: lessonId!,
      ),
      tablet: SizedBox(),
      mobile: SizedBox(),
    );
  }
}
