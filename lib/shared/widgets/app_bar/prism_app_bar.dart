import 'package:flutter/material.dart';
import '../../../core/utils/layout_utils.dart';

class PrismAppBar extends StatelessWidget implements PreferredSizeWidget {
  const PrismAppBar({
    super.key,
    required this.title,
    this.actions,
    this.onTitleTap,
  });

  final String title;
  final List<Widget>? actions;
  final VoidCallback? onTitleTap;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final canPop = ModalRoute.of(context)?.canPop ?? false;
    final tablet = isTablet(context);
    final leadingInset = MediaQuery.of(context).viewPadding.left;

    Widget? leading;
    double? leadingWidth;
    if (canPop) {
      final button = IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () => Navigator.of(context).pop(),
      );
      if (leadingInset > 0) {
        leadingWidth = leadingInset + kMinInteractiveDimension;
        leading = Padding(
          padding: EdgeInsets.only(left: leadingInset),
          child: button,
        );
      } else {
        leading = button;
      }
    }

    return AppBar(
      title: onTitleTap != null
          ? GestureDetector(onTap: onTitleTap, child: Text(title))
          : Text(title),
      centerTitle: !tablet,
      titleSpacing: tablet ? 24 : NavigationToolbar.kMiddleSpacing,
      leading: leading,
      leadingWidth: leadingWidth,
      automaticallyImplyLeading: false,
      actions: actions,
    );
  }
}
