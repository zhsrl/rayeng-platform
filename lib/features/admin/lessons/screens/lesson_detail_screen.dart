// lib/features/admin/lessons/screens/lesson_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:rayenglish/features/admin/lessons/views/desktop/lesson_detail_view_desktop.dart';
import 'package:rayenglish/features/admin/lessons/views/mobile/lesson_detail_view_mobile.dart';
import 'package:rayenglish/features/admin/lessons/views/tablet/lesson_detail_view_tablet.dart';
import '../../../../widgets/responsive_layout.dart';

class LessonDetailScreen extends StatelessWidget {
  final String lessonId;

  const LessonDetailScreen({super.key, required this.lessonId});

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobile: LessonDetailViewMobile(lessonId: lessonId),
      tablet: LessonDetailViewTablet(lessonId: lessonId),
      desktop: LessonDetailViewDesktop(lessonId: lessonId),
    );
  }
}
