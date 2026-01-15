import 'package:flutter/material.dart';
import 'package:heroicons/heroicons.dart';
import 'package:rayenglish/core/theme/app_theme.dart';
import 'package:rayenglish/core/utils/responsive_helper.dart';
import 'package:rayenglish/features/home/desktop/pages/courses_view_desktop.dart';
import 'package:rayenglish/features/home/desktop/pages/students_view_desktop.dart';

class HomeDesktopView extends StatefulWidget {
  const HomeDesktopView({super.key});

  @override
  State<HomeDesktopView> createState() => _HomeDesktopViewState();
}

class _HomeDesktopViewState extends State<HomeDesktopView> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    CoursesViewDesktop(),
    StudentsViewDesktop(),
    CoursesViewDesktop(),
    CoursesViewDesktop(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,

      body: Row(
        children: [
          NavigationRail(
            extended: false,
            backgroundColor: AppTheme.background,
            minWidth: 100,
            minExtendedWidth: 250,
            selectedLabelTextStyle: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,

              fontFamily: 'NataSans',
            ),
            unselectedLabelTextStyle: TextStyle(
              color: AppTheme.borderColor,
              fontSize: 18,
              fontFamily: 'NataSans',
            ),
            labelType: NavigationRailLabelType.selected,
            groupAlignment: 0,
            destinations: const [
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
                  HeroIcons.archiveBox,
                  style: HeroIconStyle.solid,
                ),
                selectedIcon: HeroIcon(HeroIcons.archiveBox),
                label: Text('Классы'),
              ),
              NavigationRailDestination(
                icon: HeroIcon(
                  HeroIcons.academicCap,
                  style: HeroIconStyle.solid,
                ),
                selectedIcon: HeroIcon(HeroIcons.academicCap),
                label: Text('Ученики'),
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

            selectedIndex: _selectedIndex,
            onDestinationSelected: (int index) {
              setState(() {
                _selectedIndex = index;
              });
            },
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
                    padding: EdgeInsets.all(32),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(30),
                      ),
                      border: Border.all(
                        width: 1,
                        color: AppTheme.borderColor,
                      ),
                      color: AppTheme.accent1,
                    ),
                    child: _pages.elementAt(_selectedIndex),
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
