import 'package:flutter/material.dart';

/// Light theme palette. The brand green and blue come from the logo, deepened
/// where needed so text stays readable on white.
class AppColors {
  // Brand
  static const primary = Color(0xFF0B7A47);
  static const primaryHover = Color(0xFF096238);
  static const secondary = Color(0xFF0A6CD6);
  static const primarySoft = Color(0xFFE7F6EE);
  static const secondarySoft = Color(0xFFE8F2FD);

  // Surfaces
  static const background = Colors.white;
  static const surface = Colors.white;
  static const surfaceAlt = Color(0xFFF6F8FB);
  static const border = Color(0xFFE3E8EF);

  // Text
  static const textPrimary = Color(0xFF0F172A);
  static const textSecondary = Color(0xFF475569);
  static const textMuted = Color(0xFF64748B);

  // Accents
  static const teal = Color(0xFF0F766E);
  static const pink = Color(0xFFBE185D);

  static const brandGradient = LinearGradient(colors: [primary, secondary]);
}
