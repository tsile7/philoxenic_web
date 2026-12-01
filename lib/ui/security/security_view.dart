import 'package:flutter/material.dart';
import 'package:philoxenic_web/core/design_system/colors.dart';
import 'package:philoxenic_web/core/design_system/spacing.dart';
import 'package:philoxenic_web/core/widgets/ui_kit.dart';
import 'package:philoxenic_web/core/widgets/global_footer.dart';
import 'package:flutter_animate/flutter_animate.dart';

class SecurityView extends StatelessWidget {
  const SecurityView({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
            _HeroSection(),
            _ComplianceSection(),
            _SecurityFeaturesSection(),
            _CertificationsSection(),
            _CommitmentSection(),
            const GlobalFooter(),
          ],
        ),
    );
  }
}

class _HeroSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return HeroBackground(
      child: Column(
        children: [
          const IconBadge(Icons.shield_outlined, size: 56)
              .animate(onPlay: (controller) => controller.repeat())
              .shimmer(
                duration: 2000.ms,
                color: Colors.white.withValues(alpha: 0.7),
              ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'Security & Compliance',
            textAlign: TextAlign.center,
            style: isCompact(context) ? theme.displaySmall : theme.displayLarge,
          ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.3, end: 0),
          const SizedBox(height: AppSpacing.md),
          Text(
            'Enterprise-grade security built into every layer of our platform',
            textAlign: TextAlign.center,
            style: theme.bodyLarge,
          ).animate().fadeIn(duration: 600.ms, delay: 200.ms),
        ],
      ),
    );
  }
}

class _ComplianceSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return PageSection(
      tinted: true,
      child: Column(
        children: [
          const SectionHeading(
            label: 'COMPLIANCE STANDARDS',
            title: 'Meeting Global Security Standards',
          ),
          ResponsiveGrid(
            children: [
              _ComplianceCard(
                title: 'GDPR Compliant',
                description:
                    'Full compliance with European data protection regulations.',
                icon: Icons.gavel,
                color: AppColors.secondary,
                features: [
                  'Right to be forgotten',
                  'Data portability',
                  'Consent management',
                  'Breach notifications',
                ],
                delay: 0,
              ),
              _ComplianceCard(
                title: 'ISO 27001',
                description: 'International security management standards.',
                icon: Icons.workspace_premium,
                color: AppColors.pink,
                features: [
                  'Risk assessment',
                  'Access controls',
                  'Incident management',
                  'Continuous improvement',
                ],
                delay: 400,
              ),
              _ComplianceCard(
                title: 'POPIA Compliant',
                description: 'South African data privacy protection standards.',
                icon: Icons.verified_user,
                color: AppColors.primary,
                features: [
                  'Lawful processing',
                  'Data minimization',
                  'Security safeguards',
                  'Accountability measures',
                ],
                delay: 200,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ComplianceCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final List<String> features;
  final int delay;

  const _ComplianceCard({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.features,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return HoverCard(
      accent: color,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconBadge(icon, color: color),
          const SizedBox(height: AppSpacing.md),
          Text(title, style: theme.titleLarge),
          const SizedBox(height: AppSpacing.xs),
          Text(
            description,
            style: theme.bodyMedium?.copyWith(color: AppColors.textSecondary),
          ),
          const SizedBox(height: AppSpacing.md),
          ...features.map(
            (d) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  Icon(Icons.check_circle, size: 18, color: color),
                  const SizedBox(width: 12),
                  Expanded(child: Text(d, style: theme.bodyMedium)),
                ],
              ),
            ),
          ),
        ],
      ),
    )
        .animate()
        .fadeIn(duration: 600.ms, delay: Duration(milliseconds: delay))
        .slideY(begin: 0.2, end: 0);
  }
}

class _SecurityFeaturesSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return PageSection(
      child: Column(
        children: [
          const SectionHeading(
            label: 'SECURITY FEATURES',
            title: 'Multi-Layered Protection',
          ),
          ResponsiveGrid(
            columns: 2,
            children: [
              _SecurityFeature(
                icon: Icons.lock_outline,
                title: 'End-to-End Encryption',
                description:
                    'AES-256 encryption for data at rest and TLS 1.3 for data in transit.',
                delay: 0,
              ),
              _SecurityFeature(
                icon: Icons.fingerprint,
                title: 'Multi-Factor Authentication',
                description:
                    'Additional security with SMS, email, and authenticator apps.',
                delay: 100,
              ),
              _SecurityFeature(
                icon: Icons.vpn_key,
                title: 'Secure Authentication',
                description: 'OAuth 2.0 and JWT with role-based access control.',
                delay: 200,
              ),
              _SecurityFeature(
                icon: Icons.cloud_done,
                title: 'Cloud-Native Security',
                description: '24/7 monitoring with automatic security updates.',
                delay: 300,
              ),
              _SecurityFeature(
                icon: Icons.backup,
                title: 'Automated Backups',
                description: 'Daily encrypted backups with point-in-time recovery.',
                delay: 400,
              ),
              _SecurityFeature(
                icon: Icons.bug_report,
                title: 'Vulnerability Scanning',
                description: 'Continuous testing and automated assessments.',
                delay: 500,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SecurityFeature extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final int delay;

  const _SecurityFeature({
    required this.icon,
    required this.title,
    required this.description,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return HoverCard(
      padding: const EdgeInsets.all(24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconBadge(icon, size: 24),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: theme.titleMedium),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  description,
                  style: theme.bodyMedium
                      ?.copyWith(color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
        ],
      ),
    )
        .animate()
        .fadeIn(duration: 600.ms, delay: Duration(milliseconds: delay))
        .slideY(begin: 0.2, end: 0);
  }
}

class _CertificationsSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return PageSection(
      tinted: true,
      maxWidth: 1000,
      child: Column(
        children: [
          const SectionHeading(
            label: 'INDUSTRY CERTIFICATIONS',
            title: 'Trusted by Industry Leaders',
          ),
          Wrap(
            spacing: 32,
            runSpacing: 32,
            alignment: WrapAlignment.center,
            children: [
              'SOC 2 Type II',
              'ISO 27001',
              'GDPR Ready',
              'POPIA Compliant',
              'HIPAA Compliant',
              'PCI DSS',
            ]
                .asMap()
                .entries
                .map(
                  (e) => _CertBadge(e.value, e.key),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _CertBadge extends StatefulWidget {
  final String name;
  final int index;

  const _CertBadge(this.name, this.index);

  @override
  State<_CertBadge> createState() => _CertBadgeState();
}

class _CertBadgeState extends State<_CertBadge> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
        decoration: BoxDecoration(
          color: _isHovered ? AppColors.primarySoft : AppColors.surface,
          border: Border.all(
            color: _isHovered ? AppColors.primary : AppColors.border,
            width: 1.5,
          ),
          borderRadius: BorderRadius.circular(AppRadius.pill),
        ),
        child: Text(
          widget.name,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: _isHovered ? AppColors.primary : AppColors.textSecondary,
          ),
        ),
      ),
    )
        .animate()
        .fadeIn(duration: 600.ms, delay: Duration(milliseconds: widget.index * 100))
        .scale();
  }
}

class _CommitmentSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return PageSection(
      maxWidth: 900,
      child: Column(
        children: [
          const IconBadge(Icons.security, size: 48)
              .animate(onPlay: (controller) => controller.repeat())
              .shimmer(
                duration: 2000.ms,
                color: Colors.white.withValues(alpha: 0.7),
              ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'Our Security Commitment',
            textAlign: TextAlign.center,
            style: isCompact(context)
                ? theme.headlineMedium
                : theme.displayMedium,
          ).animate().fadeIn(duration: 600.ms),
          const SizedBox(height: AppSpacing.md),
          Text(
            'Security is not just a feature—it\'s the foundation of everything we build. We continuously monitor, test, and improve our systems to protect your data and maintain your trust.',
            textAlign: TextAlign.center,
            style: theme.bodyLarge,
          ).animate().fadeIn(duration: 600.ms, delay: 200.ms),
          const SizedBox(height: AppSpacing.lg),
          const Wrap(
            spacing: AppSpacing.xl,
            runSpacing: AppSpacing.lg,
            alignment: WrapAlignment.center,
            children: [
              StatItem(value: '99.99%', label: 'Uptime SLA'),
              StatItem(value: '24/7', label: 'Security Monitoring'),
              StatItem(value: '< 1hr', label: 'Incident Response'),
            ],
          ).animate().fadeIn(duration: 600.ms, delay: 400.ms),
        ],
      ),
    );
  }
}
