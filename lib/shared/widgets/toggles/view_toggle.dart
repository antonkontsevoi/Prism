import 'package:flutter/material.dart';
import '../../../core/theme/prism_colors.dart';

class ViewToggleItem {
  const ViewToggleItem({required this.icon, required this.tooltip});

  final IconData icon;
  final String tooltip;
}

class ViewToggle extends StatelessWidget {
  const ViewToggle({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onChanged,
  }) : assert(items.length >= 2, 'ViewToggle requires at least 2 items');

  final List<ViewToggleItem> items;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  static const _padding = 4.0;
  static const _duration = Duration(milliseconds: 200);

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final indicatorBg = Theme.of(context).colorScheme.surface;

    return LayoutBuilder(
      builder: (context, constraints) {
        final cellHeight = constraints.maxHeight - _padding * 2;
        // When width is constrained (e.g. wrapped in SizedBox), stretch cells
        // to fill. When unconstrained, self-size using square cells.
        final totalWidth = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : items.length * cellHeight + _padding * 2;
        final cellWidth = (totalWidth - _padding * 2) / items.length;

        return Container(
          width: totalWidth,
          height: constraints.maxHeight,
          decoration: BoxDecoration(
            color: colors.controlBg,
            borderRadius: BorderRadius.circular(constraints.maxHeight * 0.3),
          ),
          child: Stack(
            children: [
              AnimatedPositioned(
                duration: _duration,
                curve: Curves.easeInOut,
                left: _padding + selectedIndex * cellWidth,
                top: _padding,
                width: cellWidth,
                height: cellHeight,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: indicatorBg,
                    borderRadius: BorderRadius.circular(cellHeight * 0.25),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.08),
                        blurRadius: 4,
                        offset: const Offset(0, 1),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                left: _padding,
                top: _padding,
                child: Row(
                  children: List.generate(items.length, (index) {
                    final isSelected = index == selectedIndex;
                    final iconColor = isSelected ? colors.primary : colors.secondary;

                    return Tooltip(
                      message: items[index].tooltip,
                      child: GestureDetector(
                        onTap: () => onChanged(index),
                        child: SizedBox(
                          width: cellWidth,
                          height: cellHeight,
                          child: AnimatedSwitcher(
                            duration: _duration,
                            child: Icon(
                              items[index].icon,
                              key: ValueKey(isSelected),
                              size: cellHeight * 0.5,
                              color: iconColor,
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
