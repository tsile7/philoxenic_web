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

/// Longer links risk being cut off or ignored by some mail apps. Accented
/// characters and emoji take up far more of it than plain letters.
const maxMailtoLength = 1900;

class DemoRequest {
  final String name;
  final String email;
  final String company;
  final String phone;
  final String interest;
  final String message;

  const DemoRequest({
    required this.name,
    required this.email,
    required this.company,
    required this.phone,
    required this.interest,
    required this.message,
  });

  String get subject =>
      'Demo request from ${name.trim()} (${company.trim()})';

  String get body => [
        'Full name: ${name.trim()}',
        'Work email: ${email.trim()}',
        'Company: ${company.trim()}',
        if (phone.trim().isNotEmpty) 'Phone: ${phone.trim()}',
        'Interested in: $interest',
        '',
        message.trim().replaceAll(RegExp(r'\r?\n'), '\r\n'),
      ].join('\r\n');

  /// A mailto link that opens the visitor's mail app with the request filled
  /// in. Encoded by hand: Uri's queryParameters would turn spaces into "+",
  /// which mail apps show literally.
  Uri get mailtoUri => Uri.parse(
        'mailto:$contactEmail'
        '?subject=${Uri.encodeComponent(subject)}'
        '&body=${Uri.encodeComponent(body)}',
      );

  bool get isTooLongForEmail =>
      mailtoUri.toString().length > maxMailtoLength;
}

/// Returns false if nothing could open the link.
Future<bool> openDemoRequest(Uri uri) async {
  try {
    return await launchUrl(uri);
  } catch (_) {
    return false;
  }
}
