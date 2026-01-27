// lib/features/home/desktop/home_page_desktop.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:heroicons/heroicons.dart';
import 'package:rayenglish/data/providers/theme_provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../admin/courses/screens/courses_screen.dart';

extension BuildContextTheme on BuildContext {
  AppPalette get palette => Theme.of(this).extension<AppPalette>()!;
}

class HomeDesktopView extends StatefulWidget {
  const HomeDesktopView({
    super.key,
    this.child,
  });

  final Widget? child;

  @override
  State<HomeDesktopView> createState() => _HomeDesktopViewState();
}

class _HomeDesktopViewState extends State<HomeDesktopView> {
  int _selectedIndex = 0;
  bool _isExtended = false;

  final List<Widget> _pages = [
    const CoursesScreen(),
    const Center(
      child: Text('Студенты', style: TextStyle(color: Colors.white)),
    ),
    const Center(
      child: Text('Классы', style: TextStyle(color: Colors.white)),
    ),
    const Center(
      child: Text('Настройки', style: TextStyle(color: Colors.white)),
    ),
  ];

  int _getSelectedIndex(String location) {
    if (location.startsWith('/courses')) return 0;

    return 0;
  }

  void _onItemTapped(int index, BuildContext context) {
    switch (index) {
      case 0:
        context.go('/courses');
        break;
      case 1:
        context.go('/courses');
        break;
      case 2:
        context.go('/courses');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final brightness = Theme.of(context).brightness;

    final String location = GoRouterState.of(context).uri.path;

    return Scaffold(
      backgroundColor: palette.background,
      body: Row(
        children: [
          NavigationRail(
            extended: _isExtended,
            backgroundColor: palette.secondary,
            indicatorColor: palette.primary,
            minWidth: 70,
            minExtendedWidth: 250,

            selectedLabelTextStyle: TextStyle(
              fontWeight: FontWeight.bold,
              color: palette.primary,

              fontFamily: 'GoogleSans',
            ),
            unselectedLabelTextStyle: TextStyle(
              color: palette.text.withAlpha(200),

              fontFamily: 'GoogleSans',
            ),

            useIndicator: true,
            groupAlignment: -0.9,
            leading: !_isExtended
                ? Consumer(
                    builder: (context, ref, child) {
                      final themeMode = ref.watch(themeModeProvider.notifier);
                      return GestureDetector(
                        onLongPress: () {
                          themeMode.toggle();
                        },
                        onTap: () {
                          if (context.mounted) {
                            setState(() {
                              _isExtended = true;
                            });
                          }
                        },
                        child: SvgPicture.asset(
                          'images/edu-logo.svg',
                          width: 45,
                        ),
                      );
                    },
                  )
                : Container(
                    width: 250,
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          brightness == Brightness.dark
                              ? 'images/logo-dark.svg'
                              : 'images/logo-light.svg',
                          width: 100,
                        ),
                        Consumer(
                          builder: (context, ref, child) {
                            final themeMode = ref.watch(
                              themeModeProvider.notifier,
                            );
                            return IconButton(
                              onLongPress: () {
                                themeMode.toggle();
                              },
                              onPressed: () {
                                setState(() {
                                  _isExtended = false;
                                });
                              },
                              icon: HeroIcon(
                                HeroIcons.window,
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),

            // groupAlignment: 0,
            destinations: [
              NavigationRailDestination(
                icon: HeroIcon(
                  HeroIcons.bookOpen,
                  style: HeroIconStyle.solid,
                ),

                selectedIcon: HeroIcon(HeroIcons.bookOpen),

                label: Text('Курсы'),
              ),
              NavigationRailDestination(
                icon: HeroIcon(
                  HeroIcons.academicCap,
                  style: HeroIconStyle.solid,
                ),

                selectedIcon: HeroIcon(HeroIcons.academicCap),
                label: Text('Студенты'),
              ),
              NavigationRailDestination(
                icon: HeroIcon(
                  HeroIcons.archiveBox,
                  style: HeroIconStyle.solid,
                ),
                selectedIcon: HeroIcon(HeroIcons.archiveBox),
                label: Text('Группы'),
              ),
              NavigationRailDestination(
                icon: HeroIcon(
                  HeroIcons.cog,
                  style: HeroIconStyle.solid,
                ),
                selectedIcon: HeroIcon(HeroIcons.cog),
                label: Text('Настройки'),
              ),
            ],
            selectedIndex: _getSelectedIndex(location),
            // onDestinationSelected: (int index) {
            //   setState(() {
            //     _selectedIndex = index;
            //   });
            // },
            onDestinationSelected: (index) => _onItemTapped(index, context),
          ),
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 32.0),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minWidth: 800,
                    maxWidth: 800,
                    minHeight: context.screenHeight,
                    maxHeight: context.screenHeight,
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(28),
                    clipBehavior: Clip.none,

                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(30),
                      ),
                      border: Border(
                        top: BorderSide(width: 1, color: AppTheme.borderColor),
                        left: BorderSide(width: 1, color: AppTheme.borderColor),
                        right: BorderSide(
                          width: 1,
                          color: AppTheme.borderColor,
                        ),
                      ),
                      color: palette.secondary,
                    ),
                    child: widget.child,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
