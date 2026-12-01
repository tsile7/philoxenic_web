import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:philoxenic_web/app.dart';
import 'config/privacy/cookie_consent_service.dart';
import 'config/analytics/analytics_service.dart';
import 'core/design_system/theme.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (CookieConsentService.getConsent() == true) {
    AnalyticsService.init();
  }

  await _loadFonts();

  runApp(const PhiloxenicApp());
}

/// Loads the web fonts before the first frame. Card grids measure their text
/// to size rows, and a font arriving later would leave those heights stale.
Future<void> _loadFonts() async {
  try {
    AppTheme.light; // Building the theme requests its fonts.
    await GoogleFonts.pendingFonts().timeout(const Duration(seconds: 5));
  } catch (error) {
    debugPrint('Fonts not preloaded: $error');
  }
}
