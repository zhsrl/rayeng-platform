import 'package:flutter/material.dart';
import 'package:heroicons/heroicons.dart';
import 'package:rayenglish/core/theme/app_theme.dart';
import 'package:rayenglish/core/utils/responsive_helper.dart';
import 'package:rayenglish/widgets/ray_textfield.dart';

class ContentViewDesktop extends StatefulWidget {
  const ContentViewDesktop({super.key});

  @override
  State<ContentViewDesktop> createState() => _ContentViewDesktopState();
}

class _ContentViewDesktopState extends State<ContentViewDesktop> {
  Widget _buildSearch() {
    return Column(
      children: [
        RayTextField(
          prefixIcon: HeroIcon(HeroIcons.magnifyingGlass),
          hintText: 'Поиск курсов',
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        minWidth: 800,
        maxWidth: 800,
        minHeight: context.screenHeight,
      ),
      child: Container(
        padding: EdgeInsets.all(32),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
          color: AppTheme.accent1,
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Мои курсы',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 32,
                ),
              ),
              const SizedBox(
                height: 24,
              ),
              _buildSearch(),
              const SizedBox(
                height: 24,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
