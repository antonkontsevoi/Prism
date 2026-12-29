import 'package:flutter/material.dart';
import 'hashtag_chip.dart';

class HashtagWrap extends StatelessWidget {
  const HashtagWrap({
    super.key,
    required this.tags,
    this.onTagTap,
  });

  final List<String> tags;
  final ValueChanged<String>? onTagTap;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: tags
          .map((tag) => HashtagChip(
                label: tag,
                onTap: onTagTap != null ? () => onTagTap!(tag) : null,
              ))
          .toList(),
    );
  }
}
