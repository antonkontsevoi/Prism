import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../shared/widgets/navigation/floating_nav_pill.dart';
import '../shared/widgets/navigation/tablet_tab_bar_visibility.dart';

class TabletShell extends ConsumerWidget {
  const TabletShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bottomPadding = MediaQuery.paddingOf(context).bottom;
    final tabBarVisible = ref.watch(tabletTabBarVisibleProvider);

    return Scaffold(
      body: Stack(
        children: [
          navigationShell,
          AnimatedPositioned(
            duration: const Duration(milliseconds: 200),
            bottom: tabBarVisible ? bottomPadding + 16 : -120,
            left: 0,
            right: 0,
            child: Center(
              child: FloatingNavPill(
                selectedIndex: navigationShell.currentIndex,
                onDestinationSelected: (index) => navigationShell.goBranch(
                  index,
                  initialLocation: index == navigationShell.currentIndex,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
