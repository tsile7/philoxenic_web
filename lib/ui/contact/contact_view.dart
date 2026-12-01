import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:philoxenic_web/core/design_system/colors.dart';
import 'package:philoxenic_web/core/design_system/spacing.dart';
import 'package:philoxenic_web/core/widgets/ui_kit.dart';
import 'package:philoxenic_web/core/widgets/global_footer.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:philoxenic_web/ui/contact/contact_viewmodel.dart';

class ContactView extends StatelessWidget {
  const ContactView({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
            _HeroSection(),
            _ContactFormSection(),
            _ContactInfoSection(),
            const GlobalFooter(),
          ],
        ),
    );
  }
}

class _HeroSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const PageHero(
      label: 'CONTACT US',
      title: 'Talk to Philoxenic',
      paragraphs: [
        'Let us help you scale with enterprise-grade SaaS, web and mobile solutions. Our team is ready to discuss your project.',
      ],
    );
  }
}

class _ContactFormSection extends StatefulWidget {
  @override
  State<_ContactFormSection> createState() => _ContactFormSectionState();
}

class _ContactFormSectionState extends State<_ContactFormSection> {
  // Moves the form, with everything typed into it, between the two layouts.
  final _formCardKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return PageSection(
      tinted: true,
      child: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth < 900) {
            return Column(
              children: [
                _FormCard(key: _formCardKey),
                const SizedBox(height: 48),
                _BenefitsCard(),
              ],
            );
          }
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 3, child: _FormCard(key: _formCardKey)),
              const SizedBox(width: 48),
              Expanded(flex: 2, child: _BenefitsCard()),
            ],
          );
        },
      ),
    );
  }
}

class _FormCard extends StatelessWidget {
  const _FormCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(
        isCompact(context) ? AppSpacing.md : AppSpacing.lg,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: AppColors.textPrimary.withValues(alpha: 0.07),
            blurRadius: 40,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: const _ContactForm(),
    ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.2, end: 0);
  }
}

class _ContactForm extends StatefulWidget {
  const _ContactForm();

  @override
  State<_ContactForm> createState() => _ContactFormState();
}

class _ContactFormState extends State<_ContactForm> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _company = TextEditingController();
  final _phone = TextEditingController();
  final _message = TextEditingController();
  String? _interest;
  String? _status;
  bool _submitted = false;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _company.dispose();
    _phone.dispose();
    _message.dispose();
    super.dispose();
  }

  DemoRequest get _request => DemoRequest(
        name: _name.text,
        email: _email.text,
        company: _company.text,
        phone: _phone.text,
        interest: contactInterests[_interest]!,
        message: _message.text,
      );

  Future<void> _copy(String text, String confirmation) async {
    String result;
    try {
      await Clipboard.setData(ClipboardData(text: text));
      result = confirmation;
    } catch (_) {
      result = 'Copying did not work. Please email us at $contactEmail.';
    }
    if (mounted) setState(() => _status = result);
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      setState(() {
        _submitted = true;
        _status = null;
      });
      return;
    }

    final request = _request;
    if (request.isTooLongForEmail) {
      setState(() {
        _status =
            'Your request is too long to open in an email app. Shorten your message, or copy it and email it to $contactEmail.';
      });
      return;
    }

    final opened = await openDemoRequest(request.mailtoUri);
    if (!mounted) return;

    // On the web "opened" is true even without a mail app, so never claim
    // that one did open.
    setState(() {
      _status = opened
          ? 'Press send in your email app to finish your request. If nothing opened, copy your message and email it to $contactEmail.'
          : 'We could not open your email app. Copy your message and email it to $contactEmail.';
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Form(
      key: _formKey,
      // Clears each error as soon as the visitor corrects the field.
      autovalidateMode: _submitted
          ? AutovalidateMode.onUserInteraction
          : AutovalidateMode.disabled,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Get in touch', style: theme.headlineMedium),
          const SizedBox(height: 8),
          Text(
            'Fill out the form below and we\'ll get back to you within 24 hours.',
            style:
                theme.bodyMedium?.copyWith(color: AppColors.textSecondary),
          ),
          const SizedBox(height: 40),
          _CustomTextField(
            controller: _name,
            labelText: 'Full Name *',
            inputLimit: 100,
            hintText: 'Name & Surname',
            validator: validateRequired,
          ),
          const SizedBox(height: 24),
          _CustomTextField(
            controller: _email,
            labelText: 'Work Email *',
            inputLimit: 254,
            hintText: 'john@company.com',
            keyboardType: TextInputType.emailAddress,
            validator: validateEmail,
          ),
          const SizedBox(height: 24),
          _CustomTextField(
            controller: _company,
            labelText: 'Company Name *',
            inputLimit: 100,
            hintText: 'Your Company',
            validator: validateRequired,
          ),
          const SizedBox(height: 24),
          _CustomTextField(
            controller: _phone,
            labelText: 'Phone Number',
            inputLimit: 30,
            hintText: '+27 XX XXX XXXX',
            keyboardType: TextInputType.phone,
          ),
          const SizedBox(height: 24),
          DropdownButtonFormField<String>(
            initialValue: _interest,
            isExpanded: true,
            // Matches the text fields rather than the heading font.
            style: theme.bodyLarge,
            dropdownColor: AppColors.surface,
            borderRadius: BorderRadius.circular(AppRadius.md),
            decoration: const InputDecoration(labelText: 'I\'m interested in *'),
            items: [
              for (final entry in contactInterests.entries)
                DropdownMenuItem(value: entry.key, child: Text(entry.value)),
            ],
            validator: validateRequired,
            onChanged: (value) => setState(() => _interest = value),
          ),
          const SizedBox(height: 24),
          _CustomTextField(
            controller: _message,
            labelText: 'Message *',
            hintText: 'Tell us about your project...',
            maxLines: 4,
            // Some mail apps cut off very long links.
            maxLength: 1000,
            validator: validateRequired,
          ),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: _submit,
              child: const Text('Request Demo'),
            ),
          ),
          if (_status != null) ...[
            const SizedBox(height: 16),
            Semantics(
              liveRegion: true,
              child: SelectableText(_status!, style: theme.bodyMedium),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                OutlinedButton.icon(
                  onPressed: () => _copy(
                    _request.body,
                    'Message copied. Email it to $contactEmail.',
                  ),
                  icon: const Icon(Icons.copy, size: 18),
                  label: const Text('Copy message'),
                ),
                OutlinedButton.icon(
                  onPressed: () => _copy(contactEmail, 'Address copied.'),
                  icon: const Icon(Icons.alternate_email, size: 18),
                  label: const Text('Copy address'),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String labelText;
  final String hintText;
  final int maxLines;
  final int? maxLength;

  /// Caps the input without showing a character counter.
  final int? inputLimit;
  final TextInputType? keyboardType;
  final FormFieldValidator<String>? validator;

  const _CustomTextField({
    required this.controller,
    required this.labelText,
    required this.hintText,
    this.maxLines = 1,
    this.maxLength,
    this.inputLimit,
    this.keyboardType,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      maxLength: maxLength,
      inputFormatters: [
        if (inputLimit != null) LengthLimitingTextInputFormatter(inputLimit),
      ],
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        labelText: labelText,
        hintText: hintText,
        alignLabelWithHint: maxLines > 1,
      ),
    );
  }
}

class _BenefitsCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Why Work With Us?',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 32),
        _BenefitItem(
          icon: Icons.rocket_launch,
          title: 'Fast Implementation',
          description: 'Get started quickly with our proven development process',
          delay: 0,
        ),
        const SizedBox(height: 24),
        _BenefitItem(
          icon: Icons.support_agent,
          title: 'Dedicated Support',
          description: '24/7 support team to help you succeed',
          delay: 100,
        ),
        const SizedBox(height: 24),
        _BenefitItem(
          icon: Icons.trending_up,
          title: 'Scalable Solutions',
          description: 'Built to grow with your business needs',
          delay: 200,
        ),
        const SizedBox(height: 24),
        _BenefitItem(
          icon: Icons.security,
          title: 'Enterprise Security',
          description: 'Top-level security and compliance standards',
          delay: 300,
        ),
      ],
    ).animate().fadeIn(duration: 600.ms, delay: 200.ms);
  }
}

class _BenefitItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final int delay;

  const _BenefitItem({
    required this.icon,
    required this.title,
    required this.description,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        IconBadge(icon, size: 22),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: theme.titleMedium),
              const SizedBox(height: 4),
              Text(
                description,
                style:
                    theme.bodyMedium?.copyWith(color: AppColors.textSecondary),
              ),
            ],
          ),
        ),
      ],
    )
        .animate()
        .fadeIn(duration: 600.ms, delay: Duration(milliseconds: delay))
        .slideX(begin: 0.2, end: 0);
  }
}

class _ContactInfoSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return PageSection(
      child: Column(
        children: [
          const SectionHeading(
            label: 'OTHER WAYS TO REACH US',
            title: 'Get in Touch',
          ),
          ResponsiveGrid(
            children: [
              _ContactInfoCard(
                icon: Icons.email_outlined,
                title: 'Email Us',
                content: 'info@philoxenic.co.za',
                description: 'We typically respond within 24 hours',
                delay: 0,
              ),
              _ContactInfoCard(
                icon: Icons.phone_outlined,
                title: 'Call Us',
                content: '+27 66 357 6841',
                description: 'Mon-Fri from 9am to 4pm SAST',
                delay: 200,
              ),
              _ContactInfoCard(
                icon: Icons.location_on_outlined,
                title: 'Visit Us',
                content: 'Pretoria, South Africa',
                description: 'Remote-first company',
                delay: 400,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ContactInfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String content;
  final String description;
  final int delay;

  const _ContactInfoCard({
    required this.icon,
    required this.title,
    required this.content,
    required this.description,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return HoverCard(
      child: Column(
        children: [
          IconBadge(icon),
          const SizedBox(height: AppSpacing.md),
          Text(title, textAlign: TextAlign.center, style: theme.titleLarge),
          const SizedBox(height: AppSpacing.xs),
          Text(
            content,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              color: AppColors.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            description,
            textAlign: TextAlign.center,
            style: theme.bodyMedium?.copyWith(color: AppColors.textSecondary),
          ),
        ],
      ),
    )
        .animate()
        .fadeIn(duration: 600.ms, delay: Duration(milliseconds: delay))
        .slideY(begin: 0.2, end: 0);
  }
}

