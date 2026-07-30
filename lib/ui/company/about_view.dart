import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:philoxenic_web/core/design_system/design_tokens.dart';
import 'package:philoxenic_web/core/widgets/global_footer.dart';
import 'package:philoxenic_web/core/widgets/ui_kit.dart';
import 'package:philoxenic_web/ui/company/about_viewmodel.dart';

class AboutView extends StatelessWidget {
  const AboutView({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      child: Column(
        children: [
          _HeroSection(),
          _MissionSection(),
          _ValuesSection(),
          _StatsSection(),
          _TeamSection(),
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
      eyebrow: 'About Us',
      title: 'About Philoxenic',
      heightFactor: 0.78,
      subtitle:
          'An innovative South African IT company dedicated to developing cutting-edge, user-centered software solutions for businesses and individuals. Rooted in the country\u2019s dynamic tech ecosystem and inspired by the spirit of generosity and genuine care, the company places hospitality, community, and client relationships at the heart of its work.\n\nPhiloxenic exists to make a meaningful impact\u2014combining creativity and technical expertise to deliver high-performance enterprise systems and consumer applications while upholding ethical, sustainable, and socially responsible practices.',
    );
  }
}

class _MissionSection extends StatelessWidget {
  const _MissionSection();

  @override
  Widget build(BuildContext context) {
    return PxSection(
      background: PxColors.surface,
      maxWidth: PxSpace.maxNarrow,
      child: Column(
        children: [
          const PxEyebrow('Our Mission'),
          const SizedBox(height: 28),
          PxGradientText(
            'Making IT Easier for the Next Person',
            style: Theme.of(context).textTheme.displayMedium?.copyWith(fontWeight: FontWeight.w700),
          ).animate().fadeIn(duration: PxMotion.base).slideY(begin: 0.2, end: 0),
          const SizedBox(height: 28),
          Text(
            'To deliver innovative and responsible software solutions while uplifting society through ethical practices, sustainable development, and youth empowerment.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(color: PxColors.mutedText, height: 1.8),
          ).animate().fadeIn(duration: PxMotion.base, delay: 150.ms),
        ],
      ),
    );
  }
}

class _ValuesSection extends StatelessWidget {
  const _ValuesSection();

  static const _values = [
    (Icons.handshake_outlined, 'Integrity', 'We do what\u2019s right\u2014always.'),
    (Icons.lightbulb_outline, 'Creativity', 'We solve problems with fresh, thoughtful ideas.'),
    (Icons.verified_outlined, 'Reliability', 'We build things people can depend on.'),
    (Icons.favorite_outline, 'Hospitality', 'We treat every client like a guest, not a transaction.'),
    (Icons.public_outlined, 'Social Responsibility', 'We consider our impact on people and communities.'),
  ];

  @override
  Widget build(BuildContext context) {
    return PxSection(
      child: Column(
        children: [
          const PxEyebrow('Our Values'),
          const SizedBox(height: 28),
          Text('What Drives Us',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.displayMedium?.copyWith(fontWeight: FontWeight.w700, color: Colors.white)),
          const SizedBox(height: 64),
          LayoutBuilder(builder: (context, constraints) {
            final wide = constraints.maxWidth > 900;
            return Wrap(
              spacing: 24,
              runSpacing: 24,
              children: _values.asMap().entries.map((e) {
                final (icon, title, desc) = e.value;
                return SizedBox(
                  width: wide ? (constraints.maxWidth - 24) / 2 : double.infinity,
                  child: GlassCard(
                    padding: const EdgeInsets.all(28),
                    child: Row(children: [
                      PxIconBadge(icon),
                      const SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: Colors.white)),
                            const SizedBox(height: 6),
                            Text(desc, style: TextStyle(fontSize: 14, color: PxColors.mutedText, height: 1.5)),
                          ],
                        ),
                      ),
                    ]),
                  ).animate().fadeIn(duration: PxMotion.base, delay: Duration(milliseconds: e.key * 120)).slideY(begin: 0.15, end: 0),
                );
              }).toList(),
            );
          }),
        ],
      ),
    );
  }
}

class _StatsSection extends StatelessWidget {
  const _StatsSection();

  static const _stats = [
    ('99.9%', 'Uptime SLA'),
    ('3', 'Products In Development'),
    ('7+', 'Years Experience'),
    ('24/7', 'Support Available'),
  ];

  @override
  Widget build(BuildContext context) {
    return PxSection(
      background: PxColors.surface,
      child: Column(
        children: [
          const PxEyebrow('Our Expertise'),
          const SizedBox(height: 28),
          Text('Combined Experience',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.displayMedium?.copyWith(fontWeight: FontWeight.w700, color: Colors.white)),
          const SizedBox(height: 64),
          Wrap(
            spacing: 56,
            runSpacing: 40,
            alignment: WrapAlignment.center,
            children: _stats.asMap().entries.map((e) {
              return SizedBox(
                width: 200,
                child: Column(children: [
                  PxGradientText(e.value.$1, style: const TextStyle(fontSize: 52, fontWeight: FontWeight.w900)),
                  const SizedBox(height: 8),
                  Text(e.value.$2, textAlign: TextAlign.center, style: TextStyle(fontSize: 15, color: PxColors.mutedText)),
                ]),
              ).animate().fadeIn(duration: PxMotion.base, delay: Duration(milliseconds: e.key * 120)).scale();
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class _TeamSection extends StatelessWidget {
  const _TeamSection();

  @override
  Widget build(BuildContext context) {
    return PxSection(
      background: PxColors.surfaceAlt,
      maxWidth: PxSpace.maxNarrow,
      child: GlassCard(
        padding: const EdgeInsets.all(56),
        child: Column(
          children: [
            Text('Join Our Community',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w700, color: Colors.white))
                .animate()
                .fadeIn(duration: PxMotion.base),
            const SizedBox(height: 20),
            Text(
              'We\'re always looking for talented individuals passionate about tech.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(color: PxColors.mutedText, height: 1.6),
            ).animate().fadeIn(duration: PxMotion.base, delay: 150.ms),
            const SizedBox(height: 40),
            PxButton(
              text: 'View Channel',
              primary: false,
              onPressed: () async => openWhatsAppChannel(),
            ).animate().fadeIn(duration: PxMotion.base, delay: 300.ms).scale(),
          ],
        ),
      ).animate().fadeIn(duration: PxMotion.base).slideY(begin: 0.15, end: 0),
    );
  }
}
