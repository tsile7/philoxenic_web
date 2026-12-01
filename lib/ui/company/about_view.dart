import 'package:flutter/material.dart';
import 'package:philoxenic_web/core/design_system/colors.dart';
import 'package:philoxenic_web/core/design_system/spacing.dart';
import 'package:philoxenic_web/core/widgets/ui_kit.dart';
import 'package:philoxenic_web/core/widgets/global_footer.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:philoxenic_web/ui/company/about_viewmodel.dart';

class AboutView extends StatelessWidget {
  const AboutView({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
            _HeroSection(),
            _MissionSection(),
            _ValuesSection(),
            _StatsSection(),
            _TeamSection(),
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
      label: 'ABOUT US',
      title: 'About Philoxenic',
      paragraphs: [
        'An innovative South African IT company dedicated to developing cutting-edge, user-centered software solutions for businesses and individuals. Rooted in the country’s dynamic tech ecosystem and inspired by the spirit of generosity and genuine care, the company places hospitality, community, and client relationships at the heart of its work.',
        'Philoxenic exists to make a meaningful impact—combining creativity and technical expertise to deliver high-performance enterprise systems and consumer applications while upholding ethical, sustainable, and socially responsible practices. With a vision that is global yet grounded in local values, Philoxenic is committed to empowering people, strengthening communities, and driving positive change through technology.',
      ],
    );
  }
}

class _MissionSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return PageSection(
      tinted: true,
      maxWidth: 960,
      child: Column(
        children: [
          const SectionLabel('Our Mission'),
          const SizedBox(height: AppSpacing.md),
          GradientText(
            'Making IT Easier for the Next Person',
            style: isCompact(context)
                ? theme.headlineMedium
                : theme.displayMedium,
          ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.2, end: 0),
          const SizedBox(height: AppSpacing.md),
          Text(
            'To deliver innovative and responsible software solutions while uplifting society through ethical practices, sustainable development, and youth empowerment.',
            textAlign: TextAlign.center,
            style: theme.bodyLarge,
          ).animate().fadeIn(duration: 600.ms, delay: 200.ms),
        ],
      ),
    );
  }
}

class _ValuesSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return PageSection(
      child: Column(
        children: [
          const SectionHeading(
            label: 'OUR VALUES',
            title: 'What Drives Us',
          ),
          ResponsiveGrid(
            columns: 2,
            children: [
              _ValueCard(
                icon: Icons.handshake_outlined,
                title: 'Integrity',
                description:
                    'We do what’s right—always.',
                delay: 0,
              ),
              _ValueCard(
                icon: Icons.lightbulb_outline,
                title: 'Creativity',
                description:
                    'We innovate with purpose and forward-thinking.',
                delay: 100,
              ),
              _ValueCard(
                icon: Icons.verified_user_outlined,
                title: 'Reliability',
                description:
                    'We deliver consistently and stand by our work.',
                delay: 200,
              ),
              _ValueCard(
                icon: Icons.groups_outlined,
                title: 'Hospitality & Social Responsibility',
                description:
                    'We treat every client with warmth and respect, making thoughtful choices that benefit both business and society.',
                delay: 300,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ValueCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final int delay;

  const _ValueCard({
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

class _StatsSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return PageSection(
      tinted: true,
      child: Column(
        children: [
          const SectionHeading(
            label: 'OUR EXPERTISE',
            title: 'Combined Experience',
          ),
          Wrap(
            spacing: AppSpacing.lg,
            runSpacing: AppSpacing.lg,
            alignment: WrapAlignment.center,
            children: [
              _StatItem(number: '99.9%', label: 'Uptime SLA', delay: 0),
              _StatItem(number: '10+', label: 'Projects Delivered', delay: 100),
              _StatItem(number: '7+', label: 'Years Experience', delay: 200),
              _StatItem(number: '24/7', label: 'Support Available', delay: 300),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String number;
  final String label;
  final int delay;

  const _StatItem({
    required this.number,
    required this.label,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 220,
      child: StatItem(value: number, label: label),
    )
        .animate()
        .fadeIn(duration: 600.ms, delay: Duration(milliseconds: delay))
        .scale();
  }
}

class _TeamSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const PageSection(
      child: CtaPanel(
        title: 'Join Our Community',
        message:
            'We\'re always looking for talented individuals passionate about tech.',
        buttonText: 'View Channel',
        onPressed: openWhatsAppChannel,
      ),
    );
  }
}
