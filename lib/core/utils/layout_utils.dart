import 'package:flutter/material.dart';

bool isTablet(BuildContext context) =>
    MediaQuery.sizeOf(context).shortestSide >= 600;
