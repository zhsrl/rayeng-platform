// lib/features/admin/courses/screens/course_detail_screen.dart
import 'package:flutter/material.dart';

import 'package:rayenglish/features/admin/courses/views/desktop/course_detail_view_desktop.dart';
import 'package:rayenglish/features/admin/courses/views/mobile/course_detail_view_mobile.dart';
import 'package:rayenglish/features/admin/courses/views/tablet/courses_detail_view_tablet.dart';

import '../../../../../widgets/responsive_layout.dart';

class CourseDetailScreen extends StatelessWidget {
  final String courseId;

  const CourseDetailScreen({super.key, required this.courseId});

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobile: CourseDetailViewMobile(courseId: courseId),
      tablet: CourseDetailViewTablet(courseId: courseId),
      desktop: CourseDetailViewDesktop(courseId: courseId),
    );
  }
}
