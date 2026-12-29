import 'package:flutter/material.dart';
import '../indicators/prism_loading_indicator.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/prism_colors.dart';

enum PrismButtonVariant { primary, secondary, inverted, outlined }

class PrismButton extends StatelessWidget {
  const PrismButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = PrismButtonVariant.primary,
    this.fullWidth = true,
    this.isLoading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final PrismButtonVariant variant;
  final bool fullWidth;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    final Color bg;
    final Color fg;
    final BorderSide? side;

    switch (variant) {
      case PrismButtonVariant.primary:
        bg = colors.primary;
        fg = colors.onPrimary;
        side = null;
      case PrismButtonVariant.secondary:
        bg = colors.tertiary;
        fg = colors.primary;
        side = null;
      case PrismButtonVariant.inverted:
        bg = AppColors.invertedButton;
        fg = AppColors.white;
        side = null;
      case PrismButtonVariant.outlined:
        bg = Colors.transparent;
        fg = colors.primary;
        side = BorderSide(color: colors.primary, width: 1.5);
    }

    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(100),
      side: side ?? BorderSide.none,
    );

    final style = TextButton.styleFrom(
      backgroundColor: bg,
      foregroundColor: fg,
      minimumSize: Size(fullWidth ? double.infinity : 0, 48),
      shape: shape,
      textStyle: AppTextStyles.button,
    );

    return TextButton(
      onPressed: isLoading ? null : onPressed,
      style: style,
      child: isLoading
          ? SizedBox(
              height: 20,
              width: 20,
              child: PrismLoadingIndicator(color: fg, strokeWidth: 2),
            )
          : Text(label),
    );
  }
}
