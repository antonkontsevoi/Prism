import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class PrismLoadingIndicator extends StatelessWidget {
  const PrismLoadingIndicator({super.key, this.color, this.strokeWidth = 4.0});

  final Color? color;
  final double strokeWidth;

  @override
  Widget build(BuildContext context) {
    if (Theme.of(context).platform == TargetPlatform.iOS) {
      return CupertinoActivityIndicator(color: color);
    }
    return CircularProgressIndicator(color: color, strokeWidth: strokeWidth);
  }
}
