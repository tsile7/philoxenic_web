import 'package:flutter/material.dart';
import 'package:philoxenic_web/core/design_system/colors.dart';
import 'package:philoxenic_web/core/design_system/spacing.dart';
import 'package:philoxenic_web/core/widgets/ui_kit.dart';
import 'package:go_router/go_router.dart';
import 'package:philoxenic_web/core/widgets/global_footer.dart';
import 'package:flutter_animate/flutter_animate.dart';

class ProductsView extends StatelessWidget {
  const ProductsView({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
            _HeroSection(),
            _ProductsSection(),
            _FeaturesSection(),
            _IntegrationSection(),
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
      label: 'PRODUCTS',
      title: 'Solutions That Scale With Your Business',
      paragraphs: [
        'From SaaS platforms, websites to mobile/web applications, we deliver comprehensive solutions for modern enterprises.',
      ],
    );
  }
}

class _ProductsSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return PageSection(
      tinted: true,
      child: Column(
        children: [
          const SectionHeading(
            label: 'OUR PRODUCTS',
            title: 'Comprehensive Product Suite',
          ),
          _ProductCard(
            title: 'SaaS Platforms',
            description:
                'Enterprise-grade software-as-a-service solutions built for reliability and scale.',
            features: [
              'Multi-tenant architecture',
              'Real-time analytics dashboard',
              'Role-based access control',
              'API-first design',
              'Automated billing & subscriptions',
              'Custom integrations',
            ],
            icon: Icons.cloud_outlined,
            gradientColors: [AppColors.primary, AppColors.secondary],
            delay: 0,
          ),
          const SizedBox(height: 32),
          _ProductCard(
            title: 'Web and Mobile Applications',
            description:
                'Native, cross-platform web & mobile apps delivering seamless experiences across iOS and Android.',
            features: [
              'Cross-platform development',
              'Offline-first capabilities',
              'Push notifications',
              'In-app messaging',
              'Biometric authentication',
              'App analytics',
            ],
            icon: Icons.phone_android_outlined,
            gradientColors: [AppColors.secondary, AppColors.teal],
            delay: 200,
          ),
          const SizedBox(height: 32),
          _ProductCard(
            title: 'Enterprise Solutions',
            description:
                'Custom software solutions tailored to your unique business requirements and workflows.',
            features: [
              'Custom development',
              'Legacy system modernization',
              'Workflow automation',
              'Data migration services',
              'Training & documentation',
              'Ongoing support & maintenance',
            ],
            icon: Icons.business_center_outlined,
            gradientColors: [AppColors.pink, Color(0xFF7C3AED)],
            delay: 400,
          ),
        ],
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final String title;
  final String description;
  final List<String> features;
  final IconData icon;
  final List<Color> gradientColors;
  final int delay;

  const _ProductCard({
    required this.title,
    required this.description,
    required this.features,
    required this.icon,
    required this.gradientColors,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final compact = isCompact(context);
    final inset = compact ? AppSpacing.md : AppSpacing.lg;

    final badge = Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: gradientColors),
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Icon(icon, size: 36, color: Colors.white),
    );

    final intro = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: theme.headlineMedium),
        const SizedBox(height: AppSpacing.xs),
        Text(description, style: theme.bodyLarge?.copyWith(fontSize: 16)),
      ],
    );

    return HoverCard(
      padding: EdgeInsets.zero,
      accent: gradientColors.first,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(inset),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: gradientColors
                    .map((c) => c.withValues(alpha: 0.08))
                    .toList(),
              ),
            ),
            child: compact
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      badge,
                      const SizedBox(height: AppSpacing.md),
                      intro,
                    ],
                  )
                : Row(
                    children: [
                      badge,
                      const SizedBox(width: AppSpacing.md),
                      Expanded(child: intro),
                    ],
                  ),
          ),
          Padding(
            padding: EdgeInsets.all(inset),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Key Features', style: theme.titleMedium),
                const SizedBox(height: AppSpacing.md),
                ResponsiveGrid(
                  columns: 2,
                  spacing: AppSpacing.sm,
                  children: features
                      .map(
                        (f) => Row(
                          children: [
                            Icon(
                              Icons.check_circle,
                              size: 20,
                              color: gradientColors.first,
                            ),
                            const SizedBox(width: 12),
                            Expanded(child: Text(f, style: theme.bodyMedium)),
                          ],
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: AppSpacing.md + AppSpacing.xs),
                FilledButton(
                  onPressed: () => context.goNamed('contact'),
                  style: FilledButton.styleFrom(
                    backgroundColor: gradientColors.first,
                  ),
                  child: const Text('Learn More'),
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

class _FeaturesSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return PageSection(
      child: Column(
        children: [
          const SectionHeading(
            label: 'BUILT FOR EXCELLENCE',
            title: 'Every Product Feature You Need',
          ),
          ResponsiveGrid(
            children: [
              _FeatureItem(
                icon: Icons.speed,
                title: 'Lightning Fast',
                description: 'Sub-second load times',
                delay: 0,
              ),
              _FeatureItem(
                icon: Icons.sync,
                title: 'Real-Time Sync',
                description: 'Instant data synchronization',
                delay: 100,
              ),
              _FeatureItem(
                icon: Icons.security,
                title: 'Security',
                description: 'Enterprise-grade encryption',
                delay: 200,
              ),
              _FeatureItem(
                icon: Icons.api,
                title: 'RESTful APIs',
                description: 'Comprehensive integrations',
                delay: 300,
              ),
              _FeatureItem(
                icon: Icons.language,
                title: 'Multi-Language',
                description: '50+ languages on-demand supported',
                delay: 400,
              ),
              _FeatureItem(
                icon: Icons.analytics,
                title: 'Advanced Analytics',
                description: 'Real-time insights',
                delay: 500,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FeatureItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final int delay;

  const _FeatureItem({
    required this.icon,
    required this.title,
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

class _IntegrationSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return PageSection(
      tinted: true,
      maxWidth: 1000,
      child: Column(
        children: [
          const SectionHeading(
            label: 'INTEGRATIONS',
            title: 'Connect With Your Favorite Tools',
            subtitle:
                'Our products integrate seamlessly with the tools you already use.',
          ),
          Wrap(
            spacing: 32,
            runSpacing: 32,
            alignment: WrapAlignment.center,
            children: [
              'Salesforce',
              'Stripe',
              'Slack',
              'Google',
              'Microsoft',
              'Zapier',
              'AWS',
              'Azure',
            ]
                .asMap()
                .entries
                .map(
                  (e) => Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 20,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      border: Border.all(color: AppColors.border),
                      borderRadius: BorderRadius.circular(AppRadius.md),
                    ),
                    child: Text(
                      e.value,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  )
                      .animate()
                      .fadeIn(
                        duration: 600.ms,
                        delay: Duration(milliseconds: e.key * 100),
                      )
                      .scale(),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}