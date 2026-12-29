import 'package:flutter/material.dart';
import 'tag_chip.dart';

class TagScrollRow extends StatefulWidget {
  const TagScrollRow({
    super.key,
    required this.tags,
    this.selectedTag,
    this.onTagSelected,
  });

  final List<String> tags;
  final String? selectedTag;
  final ValueChanged<String>? onTagSelected;

  @override
  State<TagScrollRow> createState() => _TagScrollRowState();
}

class _TagScrollRowState extends State<TagScrollRow> {
  late String? _selected;
  late final ScrollController _scrollController;
  bool _showLeftGradient = false;
  bool _showRightGradient = false;

  @override
  void initState() {
    super.initState();
    _selected = widget.selectedTag;
    _scrollController = ScrollController();
    _scrollController.addListener(_updateGradients);
    WidgetsBinding.instance.addPostFrameCallback((_) => _updateGradients());
  }

  void _updateGradients() {
    if (!_scrollController.hasClients) return;
    final pos = _scrollController.position;
    final showLeft = pos.pixels > 0;
    final showRight = pos.pixels < pos.maxScrollExtent;
    if (showLeft != _showLeftGradient || showRight != _showRightGradient) {
      setState(() {
        _showLeftGradient = showLeft;
        _showRightGradient = showRight;
      });
    }
  }

  @override
  void didUpdateWidget(TagScrollRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedTag != oldWidget.selectedTag) {
      _selected = widget.selectedTag;
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onTap(String tag) {
    setState(() => _selected = tag);
    widget.onTagSelected?.call(tag);
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = Theme.of(context).scaffoldBackgroundColor;
    const gradientWidth = 28.0;

    return SizedBox(
      height: 36,
      child: Stack(
        children: [
          ListView.separated(
            controller: _scrollController,
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: widget.tags.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final tag = widget.tags[index];
              return TagChip(
                label: tag,
                selected: tag == _selected,
                onTap: () => _onTap(tag),
              );
            },
          ),
          if (_showLeftGradient)
            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              width: gradientWidth,
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [bgColor, bgColor.withValues(alpha: 0)],
                    ),
                  ),
                ),
              ),
            ),
          if (_showRightGradient)
            Positioned(
              right: 0,
              top: 0,
              bottom: 0,
              width: gradientWidth,
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [bgColor.withValues(alpha: 0), bgColor],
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
