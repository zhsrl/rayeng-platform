// lib/features/admin/courses/widgets/shared/course_card.dart
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:rayenglish/data/model/course.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../../../core/utils/responsive_helper.dart';

class CourseCard extends StatefulWidget {
  final Course course;

  const CourseCard({super.key, required this.course});

  @override
  State<CourseCard> createState() => _CourseCardState();
}

class _CourseCardState extends State<CourseCard> {
  bool _onHover = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (v) {
        setState(() {
          _onHover = true;
        });
      },
      onExit: (v) {
        setState(() {
          _onHover = false;
        });
      },
      child: AnimatedScale(
        scale: _onHover ? 1.02 : 1,
        duration: Duration(milliseconds: 100),
        child: GestureDetector(
          onTap: () => context.push('/courses/${widget.course.id}'),
          child: Container(
            padding: context.responsive(
              mobile: const EdgeInsets.all(8),
              desktop: const EdgeInsets.all(16),
            ),
            // margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: AppTheme.accent1,
              borderRadius: BorderRadius.circular(
                context.responsive(mobile: 20, desktop: 30),
              ),
              border: Border.all(width: 1, color: AppTheme.borderColor),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 200,
                  width: context.screenWidth,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: widget.course.cover.isNotEmpty
                        ? Colors.transparent
                        : AppTheme.primaryColor,
                  ),
                  clipBehavior: Clip.hardEdge,
                  child: widget.course.cover.isNotEmpty
                      ? CachedNetworkImage(
                          imageUrl: widget.course.cover,
                          fit: BoxFit.cover,
                        )
                      : Center(
                          child: Text(
                            widget.course.title[0],
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppTheme.primaryColorInner,
                              fontSize: 40,
                            ),
                          ),
                        ),
                ),
                const SizedBox(
                  height: 16,
                ),
                Text(
                  widget.course.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: context.responsive(mobile: 16.0, desktop: 20.0),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  widget.course.description,

                  maxLines: context.responsive(mobile: 2, desktop: 3),
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: context.responsive(mobile: 12.0, desktop: 14.0),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
