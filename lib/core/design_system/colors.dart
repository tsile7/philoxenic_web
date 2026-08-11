import 'package:flutter/material.dart';

/// Single source of truth for every colour used on philoxenic.co.za.
///
/// This used to define a light/indigo palette that no page actually used
/// (every page hardcoded `Colors.black`, `Color(0xFF2ECC71)`, etc. directly).
/// It now defines the palette the whole site is actually built on, so
/// `AppTheme`, the navbar/footer/drawer, the cookie banner, and every page
/// all read from here.
class AppColors {
  // --- Legacy fields kept for backwards compatibility. Prefer the tokens
  // below (`void_`, `mint`, etc.) for anything new. ---
  static const primary = Color(0xFF1A237E);
  static const background = Colors.white;
  static const dark = Color(0xFF121212);

  // Base surfaces
  static const Color void_ = Color(0xFF06070A); // page background
  static const Color surface = Color(0xFF0B0D12); // section band
  static const Color surfaceAlt = Color(0xFF10131B); // raised band
  static const Color hairline = Color(0xFF20242F); // border on dark
  static const Color hairlineStrong = Color(0xFF2E3342);

  // Brand accents
  static const Color mint = Color(0xFF2ECC71);
  static const Color cyan = Color(0xFF00D4FF);
  static const Color violet = Color(0xFF7C5CFF); // Sparche
  static const Color amber = Color(0xFFFFB020); // Matoho
  static const Color ink = Color(0xFFE9EAF0); // near-white text
  static const Color mutedText = Color(0xFF8C93A6);
  static const Color faintText = Color(0xFF5A6178);

  static const LinearGradient brandGradient = LinearGradient(
    colors: [mint, cyan],
  );

  static const LinearGradient auroraGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [violet, cyan, mint],
  );

  static Color glass(double opacity) => Colors.white.withOpacity(opacity);
}
