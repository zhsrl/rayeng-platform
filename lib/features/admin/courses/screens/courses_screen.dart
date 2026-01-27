// lib/features/admin/courses/screens/courses_screen.dart
import 'package:flutter/material.dart';
import 'package:rayenglish/features/admin/courses/views/desktop/courses_view_desktop.dart';
import '../../../../widgets/responsive_layout.dart';

import '../views/tablet/courses_view_tablet.dart';
import '../views/mobile/courses_view_mobile.dart';

class CoursesScreen extends StatelessWidget {
  const CoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ResponsiveLayout(
      mobile: CoursesViewMobile(),
      tablet: CoursesViewTablet(),
      desktop: CoursesViewDesktop(),
    );
  }
}
