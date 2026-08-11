import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:philoxenic_web/core/design_system/design_tokens.dart';
import 'package:philoxenic_web/core/widgets/global_footer.dart';
import 'package:philoxenic_web/core/widgets/ui_kit.dart';

class ContactView extends StatelessWidget {
  const ContactView({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      child: Column(
        children: [
          _HeroSection(),
          _ContactFormSection(),
          _ContactInfoSection(),
          GlobalFooter(),
        ],
      ),
    );
  }
}

class _HeroSection extends StatelessWidget {
  const _HeroSection();

  @override
  Widget build(BuildContext context) {
    return const PxHero(
      eyebrow: 'Contact Us',
      title: 'Talk to Philoxenic',
      heightFactor: 0.58,
      subtitle: 'Let us help you scale with enterprise-grade SaaS, web and mobile solutions. Our team is ready to discuss your project.',
    );
  }
}

class _ContactFormSection extends StatelessWidget {
  const _ContactFormSection();

  @override
  Widget build(BuildContext context) {
    return PxSection(
      background: PxColors.surface,
      child: LayoutBuilder(builder: (context, constraints) {
        if (constraints.maxWidth < 900) {
          return const Column(children: [_FormCard(), SizedBox(height: 48), _BenefitsCard()]);
        }
        return const Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 3, child: _FormCard()),
            SizedBox(width: 48),
            Expanded(flex: 2, child: _BenefitsCard()),
          ],
        );
      }),
    );
  }
}

class _FormCard extends StatelessWidget {
  const _FormCard();

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(48),
      child: const _ContactForm(),
    ).animate().fadeIn(duration: PxMotion.base).slideY(begin: 0.15, end: 0);
  }
}

class _ContactForm extends StatelessWidget {
  const _ContactForm();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Get in touch', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w700, color: Colors.white)),
        const SizedBox(height: 8),
        Text('Fill out the form below and we\'ll get back to you within 24 hours.', style: TextStyle(color: PxColors.mutedText, fontSize: 14)),
        const SizedBox(height: 40),
        const _CustomTextField(labelText: 'Full Name *', hintText: 'Name & Surname'),
        const SizedBox(height: 24),
        const _CustomTextField(labelText: 'Work Email *', hintText: 'name@company.com'),
        const SizedBox(height: 24),
        const _CustomTextField(labelText: 'Company Name *', hintText: 'Your Company'),
        const SizedBox(height: 24),
        const _CustomTextField(labelText: 'Phone Number', hintText: '+27 XX XXX XXXX'),
        const SizedBox(height: 24),
        const _CustomDropdown(),
        const SizedBox(height: 24),
        const _CustomTextField(labelText: 'Message *', hintText: 'Tell us about your project...', maxLines: 4),
        const SizedBox(height: 32),
        SizedBox(width: double.infinity, child: PxButton(text: 'Request Demo', onPressed: () {
          //Do something after pressing button
        })),
        const SizedBox(height: 16),
        Text('By submitting this form, you agree to our Privacy Policy.', style: TextStyle(fontSize: 12, color: PxColors.faintText)),
      ],
    );
  }
}

class _CustomTextField extends StatefulWidget {
  final String labelText;
  final String hintText;
  final int maxLines;

  const _CustomTextField({required this.labelText, required this.hintText, this.maxLines = 1});

  @override
  State<_CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<_CustomTextField> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    return Focus(
      onFocusChange: (f) => setState(() => _focused = f),
      child: TextField(
        maxLines: widget.maxLines,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: widget.labelText,
          hintText: widget.hintText,
          labelStyle: TextStyle(color: _focused ? PxColors.mint : PxColors.mutedText),
          hintStyle: TextStyle(color: PxColors.faintText),
          filled: true,
          fillColor: PxColors.glass(0.03),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(PxRadius.sm), borderSide: BorderSide(color: PxColors.hairline)),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(PxRadius.sm), borderSide: BorderSide(color: PxColors.hairline)),
          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(PxRadius.sm), borderSide: const BorderSide(color: PxColors.mint, width: 1.4)),
        ),
      ),
    );
  }
}

class _CustomDropdown extends StatelessWidget {
  const _CustomDropdown();

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      dropdownColor: PxColors.surfaceAlt,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: 'What are you interested in?',
        labelStyle: TextStyle(color: PxColors.mutedText),
        filled: true,
        fillColor: PxColors.glass(0.03),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(PxRadius.sm), borderSide: BorderSide(color: PxColors.hairline)),
      ),
      items: const [
        DropdownMenuItem(value: 'sparche', child: Text('Sparche')),
        DropdownMenuItem(value: 'sax', child: Text('SAX')),
        DropdownMenuItem(value: 'custom', child: Text('Custom Software Project')),
        DropdownMenuItem(value: 'other', child: Text('Something Else')),
      ],
      onChanged: (_) {},
    );
  }
}

class _BenefitsCard extends StatelessWidget {
  const _BenefitsCard();

  static const _items = [
    (Icons.bolt_outlined, 'Fast Turnaround', 'We respond and scope quickly, so momentum never stalls.'),
    (Icons.trending_up, 'Scalable Solutions', 'Built to grow with your business needs.'),
    (Icons.security, 'Careful With Data', 'Privacy-conscious, POPIA-aligned practices by default.'),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Why work with Philoxenic', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700, color: Colors.white)),
        const SizedBox(height: 32),
        ..._items.asMap().entries.map((e) {
          final (icon, title, desc) = e.value;
          return Padding(
            padding: const EdgeInsets.only(bottom: 24),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                PxIconBadge(icon, size: 44),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white)),
                      const SizedBox(height: 4),
                      Text(desc, style: TextStyle(fontSize: 14, color: PxColors.mutedText)),
                    ],
                  ),
                ),
              ],
            ),
          ).animate().fadeIn(duration: PxMotion.base, delay: Duration(milliseconds: 150 + e.key * 100)).slideX(begin: 0.15, end: 0);
        }),
      ],
    ).animate().fadeIn(duration: PxMotion.base, delay: 150.ms);
  }
}

class _ContactInfoSection extends StatelessWidget {
  const _ContactInfoSection();

  static const _cards = [
    (Icons.email_outlined, 'Email Us', 'info@philoxenic.co.za', 'We typically respond within 24 hours'),
    (Icons.phone_outlined, 'Call Us', '+27 76 056 6738', 'Mon-Fri from 9am to 4pm SAST'),
    (Icons.location_on_outlined, 'Based In', 'Pretoria, South Africa', 'Remote-first company'),
  ];

  @override
  Widget build(BuildContext context) {
    return PxSection(
      background: PxColors.surfaceAlt,
      child: Column(
        children: [
          const PxEyebrow('Other Ways To Reach Us'),
          const SizedBox(height: 28),
          Text('Get in Touch',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.displayMedium?.copyWith(fontWeight: FontWeight.w700, color: Colors.white)),
          const SizedBox(height: 64),
          LayoutBuilder(builder: (context, constraints) {
            final wide = constraints.maxWidth > 900;
            return Wrap(
              spacing: 32,
              runSpacing: 32,
              children: _cards.asMap().entries.map((e) {
                final (icon, title, content, desc) = e.value;
                return SizedBox(
                  width: wide ? (constraints.maxWidth - 64) / 3 : double.infinity,
                  child: GlassCard(
                    child: Column(children: [
                      PxIconBadge(icon, size: 56),
                      const SizedBox(height: 20),
                      Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white)),
                      const SizedBox(height: 8),
                      Text(content, textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, color: PxColors.mint, fontWeight: FontWeight.w500)),
                      const SizedBox(height: 8),
                      Text(desc, textAlign: TextAlign.center, style: TextStyle(fontSize: 13, color: PxColors.faintText)),
                    ]),
                  ).animate().fadeIn(duration: PxMotion.base, delay: Duration(milliseconds: e.key * 150)).slideY(begin: 0.2, end: 0),
                );
              }).toList(),
            );
          }),
        ],
      ),
    );
  }
}
