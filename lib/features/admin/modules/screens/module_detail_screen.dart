// lib/features/admin/modules/screens/module_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:rayenglish/features/admin/modules/views/desktop/module_detail_view_desktop.dart';
import 'package:rayenglish/features/admin/modules/views/mobile/module_detail_view_mobile.dart';
import 'package:rayenglish/features/admin/modules/views/tablet/module_detail_view_tablet.dart';
import '../../../../widgets/responsive_layout.dart';

class ModuleDetailScreen extends StatelessWidget {
  final String moduleId;

  const ModuleDetailScreen({super.key, required this.moduleId});

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobile: ModuleDetailViewMobile(moduleId: moduleId),
      tablet: ModuleDetailViewTablet(moduleId: moduleId),
      desktop: ModuleDetailViewDesktop(moduleId: moduleId),
    );
  }
}
