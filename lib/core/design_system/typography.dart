import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'colors.dart';

/// Plus Jakarta Sans for headings, Inter for body copy.
class AppTypography {
  static TextTheme get textTheme {
    final body = GoogleFonts.interTextTheme().apply(
      bodyColor: AppColors.textPrimary,
      displayColor: AppColors.textPrimary,
    );

    TextStyle heading(TextStyle? base, double size, FontWeight weight) =>
        GoogleFonts.plusJakartaSans(
          textStyle: base,
          fontSize: size,
          fontWeight: weight,
          height: 1.15,
          letterSpacing: -size * 0.02,
        );

    return body.copyWith(
      displayLarge: heading(body.displayLarge, 60, FontWeight.w800),
      displayMedium: heading(body.displayMedium, 42, FontWeight.w800),
      displaySmall: heading(body.displaySmall, 34, FontWeight.w700),
      headlineMedium: heading(body.headlineMedium, 28, FontWeight.w700),
      headlineSmall: heading(body.headlineSmall, 22, FontWeight.w700),
      titleLarge: heading(body.titleLarge, 20, FontWeight.w700),
      titleMedium: heading(body.titleMedium, 17, FontWeight.w700),
      bodyLarge: body.bodyLarge?.copyWith(
        fontSize: 18,
        height: 1.7,
        color: AppColors.textSecondary,
      ),
      bodyMedium: body.bodyMedium?.copyWith(fontSize: 15, height: 1.6),
      bodySmall: body.bodySmall?.copyWith(
        fontSize: 13,
        height: 1.5,
        color: AppColors.textMuted,
      ),
    );
  }
}
