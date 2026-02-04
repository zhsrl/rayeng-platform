import 'package:flutter/material.dart';
import 'package:rayenglish/data/model/lesson.dart';
import 'package:rayenglish/features/admin/lessons/widgets/shared/editor_app_bar.dart';

class LessonEditorViewDesktop extends StatefulWidget {
  const LessonEditorViewDesktop({
    super.key,
    required this.lessonId,
  });

  final String lessonId;

  @override
  State<LessonEditorViewDesktop> createState() =>
      _LessonEditorViewDesktopState();
}

class _LessonEditorViewDesktopState extends State<LessonEditorViewDesktop> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: EditorAppBar(
        lesson: Lesson(title: 'English Introduction'),
      ),
    );
  }
}
