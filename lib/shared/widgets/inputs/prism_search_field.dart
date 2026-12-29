import 'package:flutter/material.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/prism_colors.dart';

class PrismSearchField extends StatefulWidget {
  const PrismSearchField({
    super.key,
    required this.controller,
    this.onChanged,
    this.onTap,
    this.hint = 'Search…',
    this.readOnly = false,
    this.autofocus = false,
  });

  final TextEditingController controller;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final String hint;
  final bool readOnly;
  final bool autofocus;

  @override
  State<PrismSearchField> createState() => _PrismSearchFieldState();
}

class _PrismSearchFieldState extends State<PrismSearchField> {
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _hasText = widget.controller.text.isNotEmpty;
    widget.controller.addListener(_onTextChanged);
  }

  @override
  void didUpdateWidget(PrismSearchField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller) {
      oldWidget.controller.removeListener(_onTextChanged);
      _hasText = widget.controller.text.isNotEmpty;
      widget.controller.addListener(_onTextChanged);
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onTextChanged);
    super.dispose();
  }

  void _onTextChanged() {
    final hasText = widget.controller.text.isNotEmpty;
    if (hasText != _hasText) {
      setState(() => _hasText = hasText);
    }
  }

  void _clear() {
    widget.controller.clear();
    widget.onChanged?.call('');
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(100),
      borderSide: BorderSide.none,
    );

    return TextField(
      controller: widget.controller,
      onChanged: widget.onChanged,
      onTap: widget.onTap,
      readOnly: widget.readOnly,
      autofocus: widget.autofocus,
      style: AppTextStyles.body.copyWith(color: colors.primary),
      decoration: InputDecoration(
        filled: true,
        fillColor: colors.inputBg,
        hintText: widget.hint,
        hintStyle: AppTextStyles.body.copyWith(color: colors.secondary),
        prefixIcon: Icon(Icons.search, color: colors.secondary, size: 20),
        suffixIcon: _hasText
            ? IconButton(
                icon: Icon(Icons.close, color: colors.secondary, size: 18),
                onPressed: _clear,
              )
            : null,
        isDense: true,
        contentPadding:
            const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        border: border,
        enabledBorder: border,
        focusedBorder: border,
      ),
    );
  }
}
