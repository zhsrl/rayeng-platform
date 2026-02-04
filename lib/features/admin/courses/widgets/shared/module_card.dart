import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:heroicons/heroicons.dart';
import 'package:rayenglish/core/theme/app_theme.dart';
import 'package:rayenglish/data/model/lesson.dart';
import 'package:rayenglish/data/model/module.dart';
import 'package:rayenglish/features/home/desktop/home_page_desktop.dart';
import 'package:rayenglish/widgets/ray_button.dart';

class ModuleCard extends ConsumerStatefulWidget {
  final int order;
  final Module module;
  final List<Lesson>? lessons;
  final String courseId;
  final Function(String moduleId) onModuleTap;

  final VoidCallback? onLessonCreateTap;

  const ModuleCard({
    super.key,
    required this.order,
    this.lessons,
    this.onLessonCreateTap,

    required this.module,
    required this.courseId,
    required this.onModuleTap,
  });

  @override
  ConsumerState<ModuleCard> createState() => _ModuleCardState();
}

class _ModuleCardState extends ConsumerState<ModuleCard> {
  bool _expanded = false;
  bool _isHover = false;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final lessons = widget.lessons ??
        [
          
        ];

    return MouseRegion(
      onEnter: (_) => setState(() => _isHover = true),
      onExit: (_) => setState(() => _isHover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            width: 1,
            color: palette.borderColor,
          ),
          color: _expanded
              ? Colors.transparent
              : (_isHover
                    ? palette.borderColor.withAlpha(50)
                    : palette.secondary),
        ),
        child: Column(
          children: [
            // Header
            GestureDetector(
              onTap: () => setState(() => _expanded = !_expanded),
              behavior: HitTestBehavior.opaque,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        _ModuleIcon(
                          order: widget.order,
                          isCardExpanded: _expanded,
                          isCardHovered: _isHover,
                        ),
                        const SizedBox(width: 16),
                        Text(
                          widget.module.title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    AnimatedRotation(
                      turns: _expanded ? 0.5 : 0,
                      duration: const Duration(milliseconds: 200),
                      child: const HeroIcon(HeroIcons.arrowSmallDown),
                    ),
                  ],
                ),
              ),
            ),

            // Expanded Content
            AnimatedSize(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              alignment: Alignment.topCenter,
              child: _expanded
                  ? Padding(
                      padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const Divider(height: 24),
                          ListView.builder(
                            itemCount: lessons.length,
                            reverse: true,
                            shrinkWrap: true,
                            itemBuilder: (context, index) {
                              final lesson = lessons[index];
                              return _LessonItem(
                                lesson: lesson,
                                onTap: () {
                                  context.push('/lesson-edit/${lesson.id}');
                                },
                              );
                            },
                          ),

                          TextButton(
                            onPressed: widget.onLessonCreateTap,
                            child: Text('+ Добавить урок'),
                          ),
                        ],
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}

class _ModuleIcon extends StatelessWidget {
  final int order;
  final bool isCardExpanded;
  final bool isCardHovered;

  const _ModuleIcon({
    required this.order,
    required this.isCardExpanded,
    required this.isCardHovered,
  });

  @override
  Widget build(BuildContext context) {
    // Assuming context.palette is available via extension
    // final palette = context.palette;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      height: 50,
      width: 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: AppTheme.accent1, // Or use palette.accent1
        boxShadow: isCardExpanded
            ? [
                BoxShadow(
                  color: Colors.white.withAlpha(50),
                  blurRadius: 10,
                ),
              ]
            : null,
      ),
      child: Center(
        child: HeroIcon(
          HeroIcons.bookOpen,
          style: HeroIconStyle.outline,
          color: isCardExpanded
              ? Colors.white
              : isCardHovered
              ? Colors.white
              : AppTheme.borderColor,
        ),
      ),
    );
  }
}

class _LessonItem extends StatefulWidget {
  final Lesson lesson;
  final VoidCallback onTap;

  const _LessonItem({
    required this.lesson,
    required this.onTap,
  });

  @override
  State<_LessonItem> createState() => _LessonItemState();
}

class _LessonItemState extends State<_LessonItem> {
  bool _isHover = false;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHover = true),
      onExit: (_) => setState(() => _isHover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: _isHover
              ? palette.background.withAlpha(100)
              : Colors.transparent,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: palette.primary.withOpacity(0.1),
                    ),
                    child: Center(
                      child: Text(
                        widget.lesson.title?[0] ?? '',
                        style: TextStyle(
                          color: palette.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      widget.lesson.title ?? 'No Title',
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
            AnimatedOpacity(
              opacity: _isHover ? 1 : 0,
              duration: const Duration(milliseconds: 200),
              child: SizedBox(
                height: 36,
                child: RayButton(
                  onPressed: widget.onTap,
                  text: 'Открыть',
                  margin: EdgeInsets.zero,
                  // Ensure RayButton supports smaller sizes or wrap appropriately
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
