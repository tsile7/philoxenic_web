import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'colors.dart';

class AppTheme {
  /// Original light theme. Kept for backwards compatibility, but nothing
  /// in the current site actually renders on this — every page is dark.
  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorSchemeSeed: AppColors.primary,
        scaffoldBackgroundColor: AppColors.background,
        textTheme: GoogleFonts.interTextTheme(),
      );

  /// The theme the site actually looks like. Every page previously
  /// hardcoded `Colors.black` and its own text styles instead of reading
  /// from a theme at all — this makes that real, so `Theme.of(context)`
  /// gives sensible values even where a widget doesn't override them.
  static ThemeData get dark {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.mint,
        brightness: Brightness.dark,
        primary: AppColors.mint,
        secondary: AppColors.cyan,
        surface: AppColors.surface,
      ),
      scaffoldBackgroundColor: AppColors.void_,
      textTheme: GoogleFonts.interTextTheme(ThemeData(brightness: Brightness.dark).textTheme),
    );

    return base.copyWith(
      textTheme: base.textTheme.copyWith(
        displayLarge: base.textTheme.displayLarge?.copyWith(color: Colors.white, fontWeight: FontWeight.w800),
        displayMedium: base.textTheme.displayMedium?.copyWith(color: Colors.white, fontWeight: FontWeight.w700),
        displaySmall: base.textTheme.displaySmall?.copyWith(color: Colors.white, fontWeight: FontWeight.w700),
        headlineMedium: base.textTheme.headlineMedium?.copyWith(color: Colors.white, fontWeight: FontWeight.w700),
        headlineSmall: base.textTheme.headlineSmall?.copyWith(color: Colors.white, fontWeight: FontWeight.w700),
        titleLarge: base.textTheme.titleLarge?.copyWith(color: AppColors.mutedText),
        titleMedium: base.textTheme.titleMedium?.copyWith(color: AppColors.mutedText),
        bodyLarge: base.textTheme.bodyLarge?.copyWith(color: AppColors.mutedText),
        bodyMedium: base.textTheme.bodyMedium?.copyWith(color: AppColors.mutedText),
      ),
      dividerColor: AppColors.hairline,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
    );
  }
}
