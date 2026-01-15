import 'package:flutter/material.dart';
import 'package:heroicons/heroicons.dart';
import 'package:rayenglish/widgets/ray_textfield.dart';

class StudentsViewDesktop extends StatefulWidget {
  const StudentsViewDesktop({super.key});

  @override
  State<StudentsViewDesktop> createState() => _StudentsViewDesktopState();
}

class _StudentsViewDesktopState extends State<StudentsViewDesktop> {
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
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Студенты',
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
    );
  }
}
