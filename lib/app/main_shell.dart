import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../core/utils/layout_utils.dart';
import 'phone_shell.dart';
import 'tablet_shell.dart';

class MainShell extends StatelessWidget {
  const MainShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    if (isTablet(context)) {
      return TabletShell(navigationShell: navigationShell);
    }

    return PhoneShell(navigationShell: navigationShell);
  }
}
