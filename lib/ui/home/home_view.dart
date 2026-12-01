import 'package:flutter/material.dart';
import 'package:philoxenic_web/core/design_system/colors.dart';
import 'package:philoxenic_web/core/design_system/spacing.dart';
import 'package:philoxenic_web/core/widgets/ui_kit.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../core/widgets/global_footer.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return const _HomeContent();
  }
}

class _HomeContent extends StatelessWidget {
  const _HomeContent();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
            _HeroSection(),
            _TrustedBySection(),
            _BenefitsSection(),
            _FeaturesSection(),
            _StepsSection(),
            _CTASection(),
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
    final headline = isCompact(context)
        ? theme.displaySmall
        : theme.displayLarge?.copyWith(fontSize: 68);

    return HeroBackground(
      minHeightFactor: 0.82,
      child: Column(
        children: [
          Text(
            'Welcome To Philoxenic',
            textAlign: TextAlign.center,
            style: headline,
          ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.3, end: 0),
          const SizedBox(height: AppSpacing.xs),
          GradientText(
            'Innovative. Reliable. Human-Centered.',
            style: headline,
          )
              .animate()
              .fadeIn(duration: 600.ms, delay: 200.ms)
              .slideY(begin: 0.3, end: 0),
          const SizedBox(height: AppSpacing.md),
          Text(
            'Philoxenic is a South African IT company dedicated to creating powerful, user-friendly software solutions for businesses and individuals. Our approach blends cutting-edge technology with the warmth, generosity, and integrity reflected in our name.',
            textAlign: TextAlign.center,
            style: theme.bodyLarge,
          )
              .animate()
              .fadeIn(duration: 600.ms, delay: 400.ms)
              .slideY(begin: 0.3, end: 0),
          const SizedBox(height: AppSpacing.lg),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            alignment: WrapAlignment.center,
            children: [
              FilledButton(
                onPressed: () => context.goNamed('contact'),
                child: const Text('Get Started'),
              ).animate().fadeIn(duration: 600.ms, delay: 600.ms).scale(),
              OutlinedButton(
                onPressed: () => context.goNamed('products'),
                child: const Text('Explore Solutions'),
              ).animate().fadeIn(duration: 600.ms, delay: 700.ms).scale(),
            ],
          ),
        ],
      ),
    );
  }
}

class _TrustedBySection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        vertical: AppSpacing.lg,
        horizontal: AppSpacing.md,
      ),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border.symmetric(
          horizontal: BorderSide(color: AppColors.border),
        ),
      ),
      child: Column(
        children: [
          const SectionLabel('Our Values')
              .animate()
              .fadeIn(duration: 600.ms),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            alignment: WrapAlignment.center,
            children: [
              'Integrity',
              'Creativity',
              'Reliability',
              'Hospiltality',
              'Social Responsibility',
            ]
                .map((name) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceAlt,
                        border: Border.all(color: AppColors.border),
                        borderRadius: BorderRadius.circular(AppRadius.pill),
                      ),
                      child: Text(
                        name,
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ))
                .toList(),
          ).animate().fadeIn(duration: 600.ms, delay: 200.ms),
        ],
      ),
    );
  }
}

class _BenefitsSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const PageSection(
      tinted: true,
      child: Column(
        children: [
          SectionHeading(label: 'Benefits', title: 'Why Choose Us?'),
          ResponsiveGrid(
            children: [
              _BenefitCard(
                icon: Icons.trending_up,
                title: 'Client-focused Approach',
                description:
                    'Putting the client’s needs first and delivering tailored solutions that create real value.',
                delay: 0,
              ),
              _BenefitCard(
                icon: Icons.attach_money,
                title: 'Ethical & Sustainable Practices',
                description:
                    'Acting with integrity while making socially and environmentally responsible decisions.',
                delay: 200,
              ),
              _BenefitCard(
                icon: Icons.auto_awesome,
                title: 'Empowering Technology + People',
                description:
                    'Using technology to drive results while supporting people’s growth and success.',
                delay: 400,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _BenefitCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final int delay;

  const _BenefitCard({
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconBadge(icon),
          const SizedBox(height: AppSpacing.md),
          Text(title, style: theme.titleLarge),
          const SizedBox(height: AppSpacing.xs),
          Text(
            description,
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

class _FeaturesSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const PageSection(
      child: Column(
        children: [
          SectionHeading(
            label: 'Features',
            title: 'What Our Solutions Can Do For You',
          ),
          ResponsiveGrid(
            children: [
              _ServiceCard(
                icon: Icons.code,
                title: 'Custom Software Development',
                description:
                    'We design and build tailored software solutions engineered to meet unique business needs, enhance workflows, and drive long-term growth.',
                delay: 0,
              ),
              _ServiceCard(
                icon: Icons.web,
                title: 'Web Application Development',
                description:
                    'Modern, fast, secure, and responsive web apps that deliver seamless user experiences across all devices.',
                delay: 100,
              ),
              _ServiceCard(
                icon: Icons.phone_iphone,
                title: 'Mobile Application Development',
                description:
                    'Intuitive and scalable Android and iOS mobile applications that keep users engaged and connected.',
                delay: 200,
              ),
              _ServiceCard(
                icon: Icons.settings_suggest,
                title: 'Business Systems & Automation',
                description:
                    'Improve efficiency and reduce manual work with bespoke systems and automated workflows that simplify operations.',
                delay: 300,
              ),
              _ServiceCard(
                icon: Icons.design_services,
                title: 'UI/UX Design',
                description:
                    'Human-centered design that ensures your product is visually engaging, intuitive, and easy to use.',
                delay: 400,
              ),
              _ServiceCard(
                icon: Icons.support_agent,
                title: 'IT Consulting & Support',
                description:
                    'Expert guidance to help you make the right technology decisions—plus ongoing support to keep your systems running smoothly.',
                delay: 500,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final int delay;

  const _ServiceCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return HoverCard(
      accent: AppColors.secondary,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconBadge(icon, color: AppColors.secondary),
          const SizedBox(height: AppSpacing.md),
          Text(title, style: theme.titleLarge),
          const SizedBox(height: AppSpacing.xs),
          Text(
            description,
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

class _StepsSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const PageSection(
      tinted: true,
      child: Column(
        children: [
          SectionHeading(label: '3 Simple Reasons', title: 'Why We Are Here'),
          ResponsiveGrid(
            children: [
              _StepItem(
                number: '01',
                title: 'Purpose',
                description:
                    'We go beyond software, focusing on sustainability, ethics, and meaningful community impact—not just financial success.',
                delay: 0,
              ),
              _StepItem(
                number: '02',
                title: 'Potential',
                description:
                    'We create innovative, user-focused software that combines advanced technology and strategic thinking to deliver high-performance, human-centered digital solutions.',
                delay: 200,
              ),
              _StepItem(
                number: '03',
                title: 'Destiny',
                description:
                    'Philoxenic aims to grow locally and globally by delivering innovative, responsible technology that empowers people and businesses while driving positive change.',
                delay: 400,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StepItem extends StatelessWidget {
  final String number;
  final String title;
  final String description;
  final int delay;

  const _StepItem({
    required this.number,
    required this.title,
    required this.description,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return HoverCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GradientText(number, style: theme.displayMedium),
          const SizedBox(height: AppSpacing.sm),
          Text(title, style: theme.headlineSmall),
          const SizedBox(height: AppSpacing.xs),
          Text(
            description,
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

class _CTASection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return PageSection(
      child: CtaPanel(
        title: 'Ready To Optimize Your Business Operations?',
        message:
            'Contact us today for a personalized consultation and see how our solutions can help your business.',
        buttonText: 'Contact Us',
        onPressed: () => context.goNamed('contact'),
      ),
    );
  }
}
