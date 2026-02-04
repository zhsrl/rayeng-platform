import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutty_heroicons/flutty_hero_icon.dart';
import 'package:flutty_heroicons/flutty_heroicons.dart';
import 'package:go_router/go_router.dart';
import 'package:rayenglish/data/model/lesson.dart';
import 'package:rayenglish/features/home/desktop/home_page_desktop.dart';
import 'package:rayenglish/widgets/ray_button.dart';

class EditorAppBar extends StatelessWidget implements PreferredSizeWidget {
  const EditorAppBar({
    super.key,
    required this.lesson,
  });

  final Lesson lesson;

  static const double _toolbarHeight = 70.0;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: palette.secondary,
      toolbarHeight: _toolbarHeight,
      titleSpacing: 16,
      title: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SvgPicture.asset(
            'assets/images/edu-logo.svg',
            width: 40,
          ),
          const SizedBox(
            width: 16,
          ),
          Text(
            lesson.title ?? '',
            style: TextStyle(),
          ),
        ],
      ),
      actionsPadding: EdgeInsets.only(
        right: 16,
      ),
      actions: [
        IconButton.filled(
          onPressed: () {},
          icon: HeroIcon(
            HeroIcons.cog6Tooth,
            style: HeroIconStyle.solid,
          ),
        ),
        RayButton(
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go('/courses');
            }
          },
          text: 'Выйти',
          margin: EdgeInsets.zero,
        ),
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(_toolbarHeight);
}
