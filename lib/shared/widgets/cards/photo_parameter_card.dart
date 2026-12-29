import 'package:flutter/material.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/prism_colors.dart';

class PhotoParameterCard extends StatelessWidget {
  const PhotoParameterCard({
    super.key,
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: AppTextStyles.caption.copyWith(color: colors.secondary),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: AppTextStyles.parameterValue.copyWith(color: colors.primary),
          ),
        ],
      ),
    );
  }
}
