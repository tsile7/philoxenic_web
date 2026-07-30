/// Single source of truth for spacing and layout width constants.
class AppSpacing {
  // Original scale, kept unchanged so any existing usage still compiles.
  static const double xs = 8;
  static const double sm = 16;
  static const double md = 24;
  static const double lg = 48;
  static const double xl = 72;

  // Additions used by the section/hero layout system.
  static const double xxl = 80;
  static const double xxxl = 128;
  static const double maxContent = 1200;
  static const double maxNarrow = 860;
}
