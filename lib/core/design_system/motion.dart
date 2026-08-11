import 'package:flutter/animation.dart';

/// Single source of truth for animation durations/curves used across the site.
class AppMotion {
  static const Duration fast = Duration(milliseconds: 200);
  static const Duration base = Duration(milliseconds: 550);
  static const Duration slow = Duration(milliseconds: 900);
  static const Curve ease = Curves.easeOutCubic;
}
