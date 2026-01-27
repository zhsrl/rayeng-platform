// lib/features/admin/sections/screens/section_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:rayenglish/features/admin/sections/views/desktop/section_detail_view_desktop.dart';
import 'package:rayenglish/features/admin/sections/views/mobile/section_detail_view_mobile.dart';
import 'package:rayenglish/features/admin/sections/views/tablet/section_detail_view_tablet.dart';
import '../../../../widgets/responsive_layout.dart';

class SectionDetailScreen extends StatelessWidget {
  final String sectionId;

  const SectionDetailScreen({super.key, required this.sectionId});

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobile: SectionDetailViewMobile(sectionId: sectionId),
      tablet: SectionDetailViewTablet(sectionId: sectionId),
      desktop: SectionDetailViewDesktop(sectionId: sectionId),
    );
  }
}
