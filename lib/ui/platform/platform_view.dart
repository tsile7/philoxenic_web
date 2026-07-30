import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:philoxenic_web/core/design_system/design_tokens.dart';
import '../../core/widgets/global_footer.dart';
import '../../core/widgets/ui_kit.dart';

class PlatformView extends StatelessWidget {
  const PlatformView({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      child: Column(
        children: [
          _HeroSection(),
          _ArchitectureSection(),
          _TechnologyStackSection(),
          _BenefitsSection(),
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
      eyebrow: 'Platform',
      title: 'Scalable SaaS',
      accentLine: 'Platform Architecture',
      heightFactor: 0.7,
      subtitle: 'Built on cloud-native principles with enterprise-grade reliability, security, and performance at its core.',
    );
  }
}

class _ArchitectureSection extends StatelessWidget {
  const _ArchitectureSection();

  static const _cards = [
    ('Microservices', 'Independent services that scale independently with fault tolerance.',
        ['Service isolation', 'Independent scaling', 'Technology flexibility', 'Fault tolerance']),
    ('API Gateway', 'Centralized entry point with security, rate limiting, and monitoring.',
        ['Request routing', 'Load balancing', 'Authentication', 'API versioning']),
    ('Data Layer', 'Distributed storage with caching and real-time synchronization.',
        ['Multi-database support', 'Real-time sync', 'Data encryption', 'Automatic backups']),
  ];

  @override
  Widget build(BuildContext context) {
    return PxSection(
      background: PxColors.surface,
      child: Column(
        children: [
          const PxEyebrow('Architecture'),
          const SizedBox(height: 28),
          Text('Cloud-Native Design',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.displayMedium?.copyWith(fontWeight: FontWeight.w700, color: Colors.white)),
          const SizedBox(height: 64),
          LayoutBuilder(builder: (context, constraints) {
            final wide = constraints.maxWidth > 900;
            return Wrap(
              spacing: 32,
              runSpacing: 32,
              children: _cards.asMap().entries.map((e) {
                final (title, desc, features) = e.value;
                return SizedBox(
                  width: wide ? (constraints.maxWidth - 64) / 3 : double.infinity,
                  child: GlassCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: Colors.white)),
                        const SizedBox(height: 14),
                        Text(desc, style: TextStyle(fontSize: 14, color: PxColors.mutedText, height: 1.6)),
                        const SizedBox(height: 20),
                        ...features.map((f) => Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: Row(children: [
                                Icon(Icons.check_circle_outline, size: 16, color: PxColors.mint),
                                const SizedBox(width: 8),
                                Expanded(child: Text(f, style: TextStyle(fontSize: 13, color: PxColors.mutedText))),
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

class _TechnologyStackSection extends StatelessWidget {
  const _TechnologyStackSection();

  static const _tech = [
    ('Flutter', Icons.phone_android),
    ('Dart', Icons.code),
    ('SQLite', Icons.storage),
    ('go_router', Icons.alt_route),
    ('REST APIs', Icons.api),
    ('AWS', Icons.cloud),
    ('Docker', Icons.view_in_ar),
    ('CI/CD', Icons.integration_instructions_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    return PxSection(
      child: Column(
        children: [
          const PxEyebrow('Technology Stack'),
          const SizedBox(height: 28),
          Text('Modern, Battle-Tested Technologies',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.displayMedium?.copyWith(fontWeight: FontWeight.w700, color: Colors.white)),
          const SizedBox(height: 64),
          Wrap(
            spacing: 20,
            runSpacing: 20,
            alignment: WrapAlignment.center,
            children: _tech.asMap().entries.map((e) {
              final (name, icon) = e.value;
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
                decoration: BoxDecoration(
                  color: PxColors.glass(0.03),
                  border: Border.all(color: PxColors.hairline),
                  borderRadius: BorderRadius.circular(PxRadius.sm),
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Icon(icon, size: 20, color: PxColors.mint),
                  const SizedBox(width: 8),
                  Text(name, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Colors.white)),
                ]),
              ).animate().fadeIn(duration: PxMotion.base, delay: Duration(milliseconds: e.key * 90)).scale();
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class _BenefitsSection extends StatelessWidget {
  const _BenefitsSection();

  static const _benefits = [
    (Icons.bolt, 'High Performance', 'Sub-second response times'),
    (Icons.shield, 'Enterprise Security', 'Bank-level encryption'),
    (Icons.auto_awesome, 'Auto-Scaling', 'Handle traffic spikes'),
    (Icons.update, 'Zero-Downtime', 'Seamless deployments'),
  ];

  @override
  Widget build(BuildContext context) {
    return PxSection(
      background: PxColors.surface,
      child: Column(
        children: [
          const PxEyebrow('Platform Benefits'),
          const SizedBox(height: 28),
          Text('Why Our Platform Stands Out',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.displayMedium?.copyWith(fontWeight: FontWeight.w700, color: Colors.white)),
          const SizedBox(height: 64),
          LayoutBuilder(builder: (context, constraints) {
            final wide = constraints.maxWidth > 900;
            return Wrap(
              spacing: 24,
              runSpacing: 24,
              children: _benefits.asMap().entries.map((e) {
                final (icon, title, desc) = e.value;
                return SizedBox(
                  width: wide ? (constraints.maxWidth - 24) / 2 : double.infinity,
                  child: GlassCard(
                    padding: const EdgeInsets.all(24),
                    child: Row(children: [
                      PxIconBadge(icon, size: 44),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white)),
                            const SizedBox(height: 4),
                            Text(desc, style: TextStyle(fontSize: 13, color: PxColors.mutedText)),
                          ],
                        ),
                      ),
                    ]),
                  ).animate().fadeIn(duration: PxMotion.base, delay: Duration(milliseconds: e.key * 100)).slideX(begin: -0.1, end: 0),
                );
              }).toList(),
            );
          }),
        ],
      ),
    );
  }
}
