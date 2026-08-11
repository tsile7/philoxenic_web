import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:philoxenic_web/core/design_system/design_tokens.dart';
import '../../core/widgets/global_footer.dart';
import '../../core/widgets/ui_kit.dart';

class SecurityView extends StatelessWidget {
  const SecurityView({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      child: Column(
        children: [
          _HeroSection(),
          _ComplianceSection(),
          _CommitmentSection(),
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
    return PxHero(
      eyebrow: 'Security & Compliance',
      title: 'Security, Built Into',
      accentLine: 'Every Layer',
      heightFactor: 0.7,
      subtitle: 'We design our products with data protection and responsible handling of user information from day one.',
      leadingIcon: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [PxColors.mint.withOpacity(0.2), PxColors.mint.withOpacity(0.04)]),
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.shield_outlined, size: 64, color: PxColors.mint),
      ).animate(onPlay: (c) => c.repeat()).shimmer(duration: 2200.ms, color: PxColors.mint.withOpacity(0.35)),
    );
  }
}

class _ComplianceSection extends StatelessWidget {
  const _ComplianceSection();

  static const _cards = [
    ('Data Privacy by Design', Icons.gavel, PxColors.mint,
        'Personal data is only collected where it\u2019s genuinely needed, with clear reasoning behind every field we ask a user for.',
        ['Data minimization', 'Purpose limitation', 'User consent flows', 'Transparent policies']),
    ('Local-First Storage', Icons.storage, PxColors.violet,
        'Where possible, sensitive data lives on-device in versioned local storage rather than being pushed to the cloud by default.',
        ['On-device SQLite', 'Schema-safe migrations', 'Encrypted at rest', 'User-controlled export']),
    ('POPIA-Aligned Practices', Icons.verified_user, PxColors.cyan,
        'As a South African company, our data-handling approach is built around POPIA\u2019s principles from the ground up.',
        ['Lawful processing', 'Accountability', 'Security safeguards', 'Right to access']),
  ];

  @override
  Widget build(BuildContext context) {
    return PxSection(
      background: PxColors.surface,
      child: Column(
        children: [
          const PxEyebrow('Our Approach'),
          const SizedBox(height: 28),
          Text('How We Handle Data',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.displayMedium?.copyWith(fontWeight: FontWeight.w700, color: Colors.white)),
          const SizedBox(height: 64),
          LayoutBuilder(builder: (context, constraints) {
            final wide = constraints.maxWidth > 900;
            return Wrap(
              spacing: 32,
              runSpacing: 32,
              children: _cards.asMap().entries.map((e) {
                final (title, icon, color, desc, features) = e.value;
                return SizedBox(
                  width: wide ? (constraints.maxWidth - 64) / 3 : double.infinity,
                  child: GlassCard(
                    accent: color,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        PxIconBadge(icon, color: color),
                        const SizedBox(height: 20),
                        Text(title, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700, color: Colors.white)),
                        const SizedBox(height: 10),
                        Text(desc, style: TextStyle(fontSize: 14, color: PxColors.mutedText, height: 1.6)),
                        const SizedBox(height: 18),
                        ...features.map((f) => Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: Row(children: [
                                Icon(Icons.check_circle_outline, size: 15, color: color),
                                const SizedBox(width: 8),
                                Expanded(child: Text(f, style: TextStyle(fontSize: 12.5, color: PxColors.mutedText))),
                              ]),
                            )),
                      ],
                    ),
                  ).animate().fadeIn(duration: PxMotion.base, delay: Duration(milliseconds: e.key * 150)).slideY(begin: 0.15, end: 0),
                );
              }).toList(),
            );
          }),
        ],
      ),
    );
  }
}

class _CommitmentSection extends StatelessWidget {
  const _CommitmentSection();

  @override
  Widget build(BuildContext context) {
    return PxSection(
      maxWidth: PxSpace.maxNarrow,
      child: Column(
        children: [
          Icon(Icons.security, size: 64, color: PxColors.mint)
              .animate(onPlay: (c) => c.repeat())
              .shimmer(duration: 2200.ms, color: PxColors.mint.withOpacity(0.35)),
          const SizedBox(height: 40),
          Text('Our Security Commitment',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.displayMedium?.copyWith(fontWeight: FontWeight.w700, color: Colors.white))
              .animate()
              .fadeIn(duration: PxMotion.base),
          const SizedBox(height: 24),
          Text(
            'Security is not just a feature\u2014it\'s the foundation of everything we build. We continuously review, test, and improve our products to protect user data and maintain trust.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(color: PxColors.mutedText, height: 1.6),
          ).animate().fadeIn(duration: PxMotion.base, delay: 150.ms),
        ],
      ),
    );
  }
}
