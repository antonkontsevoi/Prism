import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../widgets/navigation/tablet_tab_bar_visibility.dart';

/// Mix into a [ConsumerState] to hide the floating tablet tab bar
/// (`TabletShell`) for the lifetime of that screen.
///
/// Has no effect on phones — `PhoneShell` doesn't read the underlying
/// provider — so it's safe to apply regardless of form factor.
mixin HidesTabletTabBar<T extends ConsumerStatefulWidget>
    on ConsumerState<T> {
  StateController<bool>? _tabBarVisibility;

  @override
  void initState() {
    super.initState();
    // Capture the controller now (a read, not a write — safe during
    // initState), but defer the actual write. Setting `.state` here
    // directly would notify listeners (e.g. TabletShell) while the
    // widget tree is still building this screen, which Riverpod forbids.
    _tabBarVisibility = ref.read(tabletTabBarVisibleProvider.notifier);
    Future(() => _tabBarVisibility?.state = false);
  }

  @override
  void dispose() {
    // Write via the captured controller, not `ref`, since `ref` is no
    // longer safe to use once this State is disposed. Deferred for the
    // same build-phase reason as above.
    final controller = _tabBarVisibility;
    Future(() => controller?.state = true);
    super.dispose();
  }
}
