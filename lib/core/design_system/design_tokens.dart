/// Compatibility layer.
///
/// This file used to define its own colour/spacing/radius/motion constants
/// in parallel with `colors.dart` / `spacing.dart`, which would have left
/// two competing sources of truth. It now just aliases the canonical
/// tokens, so `ui_kit.dart` and every page file that already imports
/// `PxColors`, `PxSpace`, `PxRadius`, and `PxMotion` keep working unchanged,
/// while `colors.dart` / `spacing.dart` / `radius.dart` / `motion.dart`
/// remain the single place to actually edit values.
library design_tokens;

import 'colors.dart';
import 'spacing.dart';
import 'radius.dart';
import 'motion.dart';

typedef PxColors = AppColors;
typedef PxSpace = AppSpacing;
typedef PxRadius = AppRadius;
typedef PxMotion = AppMotion;
