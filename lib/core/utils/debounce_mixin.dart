import 'dart:async';
import 'package:flutter/widgets.dart';

mixin DebounceMixin<T extends StatefulWidget> on State<T> {
  Timer? _debounceTimer;

  void debounce(
    VoidCallback action, {
    Duration duration = const Duration(milliseconds: 450),
  }) {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(duration, action);
  }

  void cancelDebounce() {
    _debounceTimer?.cancel();
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    super.dispose();
  }
}
