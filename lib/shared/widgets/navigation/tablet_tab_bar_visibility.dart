import 'package:flutter_riverpod/legacy.dart';

/// Whether the tablet floating tab bar (see `TabletShell`) should be shown.
///
/// Toggled via [HidesTabletTabBar] — screens that want to hide the tab bar
/// (e.g. immersive detail screens) mix it in rather than touching this
/// provider directly.
final tabletTabBarVisibleProvider = StateProvider<bool>((ref) => true);
