import 'package:url_launcher/url_launcher.dart';

const contactEmail = 'info@philoxenic.co.za';

/// Services offered in the "I'm interested in" dropdown.
const contactInterests = {
  'custom': 'Custom Software Development',
  'mobile': 'Web & Mobile Application Solutions',
  'business': 'Business Systems & Automation',
  'ux': 'UX/UI Design & Digital Experience',
  'consulting': 'IT Consulting Services & Support',
};

String? validateRequired(String? value) =>
    (value == null || value.trim().isEmpty) ? 'This field is required' : null;

String? validateEmail(String? value) {
  final missing = validateRequired(value);
  if (missing != null) return missing;
  return RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(value!.trim())
      ? null
      : 'Enter a valid email address';
}

/// A mailto link that opens the visitor's mail app with the request filled in.
Uri buildDemoRequestUri({
  required String name,
  required String email,
  required String company,
  required String phone,
  required String interest,
  required String message,
}) {
  final subject = 'Demo request from ${name.trim()} (${company.trim()})';
  final body = [
    'Full name: ${name.trim()}',
    'Work email: ${email.trim()}',
    'Company: ${company.trim()}',
    if (phone.trim().isNotEmpty) 'Phone: ${phone.trim()}',
    'Interested in: $interest',
    '',
    message.trim().replaceAll(RegExp(r'\r?\n'), '\r\n'),
  ].join('\r\n');

  // Encoded by hand: Uri's queryParameters would turn spaces into "+", which
  // mail apps show literally.
  return Uri.parse(
    'mailto:$contactEmail'
    '?subject=${Uri.encodeComponent(subject)}'
    '&body=${Uri.encodeComponent(body)}',
  );
}

/// Returns false if nothing could open the link.
Future<bool> openDemoRequest(Uri uri) async {
  try {
    return await launchUrl(uri);
  } catch (_) {
    return false;
  }
}
