// lib/features/admin/lessons/widgets/shared/reorderable_section_list.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heroicons/heroicons.dart';
import 'package:rayenglish/data/model/section.dart';
import '../../../../../core/theme/app_theme.dart';

import '../../../../../data/providers/section_provider.dart';

class ReorderableSectionList extends ConsumerStatefulWidget {
  final List<Section> sections;
  final String lessonId;
  final Function(String sectionId) onSectionTap;

  const ReorderableSectionList({
    super.key,
    required this.sections,
    required this.lessonId,
    required this.onSectionTap,
  });

  @override
  ConsumerState<ReorderableSectionList> createState() =>
      _ReorderableSectionListState();
}

class _ReorderableSectionListState
    extends ConsumerState<ReorderableSectionList> {
  late List<Section> _sections;

  @override
  void initState() {
    super.initState();
    _sections = List.from(widget.sections);
  }

  @override
  void didUpdateWidget(ReorderableSectionList oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.sections != widget.sections) {
      _sections = List.from(widget.sections);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ReorderableListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _sections.length,
      onReorder: (oldIndex, newIndex) async {
        if (oldIndex < newIndex) newIndex -= 1;
        setState(() {
          final item = _sections.removeAt(oldIndex);
          _sections.insert(newIndex, item);
        });

        final updates = _sections
            .asMap()
            .entries
            .map((e) => {'id': e.value.id, 'order_index': e.key})
            .toList();

        final repository = ref.read(sectionRepositoryProvider);
        await repository.updateSectionsOrder(updates);
        ref.invalidate(sectionsProvider(widget.lessonId));
      },
      itemBuilder: (context, index) {
        final section = _sections[index];
        return InkWell(
          key: ValueKey(section.id),
          onTap: () => widget.onSectionTap(section.id),
          child: Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppTheme.background,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(width: 1, color: AppTheme.borderColor),
            ),
            child: Row(
              children: [
                const HeroIcon(
                  HeroIcons.bars3,
                  color: Colors.white,
                  size: 20,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    section.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const HeroIcon(
                  HeroIcons.chevronRight,
                  color: Colors.white,
                  size: 20,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
