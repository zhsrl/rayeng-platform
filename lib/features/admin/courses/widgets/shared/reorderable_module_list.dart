import 'package:dashed_border/dashed_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heroicons/heroicons.dart';
import 'package:rayenglish/data/model/module.dart';
import 'package:rayenglish/features/home/desktop/home_page_desktop.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../../../data/providers/module_provider.dart';

class ReorderableModuleList extends ConsumerStatefulWidget {
  final List<Module> modules;
  final String courseId;
  final Function(String moduleId) onModuleTap;

  const ReorderableModuleList({
    super.key,
    required this.modules,
    required this.courseId,
    required this.onModuleTap,
  });

  @override
  ConsumerState<ReorderableModuleList> createState() =>
      _ReorderableModuleListState();
}

class _ReorderableModuleListState extends ConsumerState<ReorderableModuleList> {
  late List<Module> _modules;

  @override
  void initState() {
    super.initState();
    _modules = List.from(widget.modules);
  }

  @override
  void didUpdateWidget(ReorderableModuleList oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.modules != widget.modules) {
      _modules = List.from(widget.modules);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ReorderableListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      buildDefaultDragHandles: false,
      itemCount: _modules.length,
      reverse: true,
      onReorder: (oldIndex, newIndex) async {
        if (oldIndex < newIndex) newIndex -= 1;
        setState(() {
          final item = _modules.removeAt(oldIndex);
          _modules.insert(newIndex, item);
        });

        final updates = _modules
            .asMap()
            .entries
            .map((e) => {'id': e.value.id, 'order_index': e.key})
            .toList();

        final repository = ref.read(moduleRepositoryProvider);
        await repository.updateModulesOrder(updates);
        ref.invalidate(modulesProvider(widget.courseId));
      },
      itemBuilder: (context, index) {
        final module = _modules[index];
        // Используем отдельный виджет для каждого элемента
        return _ModuleItem(
          key: ValueKey(module.id),
          index: index, // Важно для ReorderableListView
          module: module,
          onTap: () => widget.onModuleTap(module.id),
        );
      },
    );
  }
}

// Вынесли элемент в отдельный виджет с собственным состоянием
class _ModuleItem extends StatefulWidget {
  final Module module;
  final VoidCallback onTap;
  final int index;

  const _ModuleItem({
    required Key key, // Key обязателен для ReorderableListView
    required this.module,
    required this.onTap,
    required this.index,
  }) : super(key: key);

  @override
  State<_ModuleItem> createState() => _ModuleItemState();
}

class _ModuleItemState extends State<_ModuleItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    // Получаем палитру через контекст внутри этого виджета
    final palette = context.palette;

    return GestureDetector(
      onTap: widget.onTap,
      child: MouseRegion(
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),

        child: Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: palette.background,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              width: 1,
              color: _isHovered
                  ? palette.primary.withAlpha(200)
                  : palette.borderColor,
            ),
          ),
          child: Row(
            children: [
              const HeroIcon(
                HeroIcons.bookmark,
                color: Colors.white,
                size: 20,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  widget.module.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              ReorderableDragStartListener(
                index: widget.index,
                child: HeroIcon(
                  HeroIcons.bars4, // Твоя новая иконка
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
