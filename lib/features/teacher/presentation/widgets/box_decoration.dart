import 'package:flutter/material.dart';

abstract class AppBoxDecoration {
  static BoxDecoration glassDecoration({
    double radius = 25,
  }) {
    return BoxDecoration(
      color: Colors.white.withOpacity(0.08),
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(
        color: Colors.white.withOpacity(0.3),
        width: 1.5,
      ),
    );
  }
}