import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:philoxenic_web/core/design_system/design_tokens.dart';
import '../../core/widgets/global_footer.dart';
import '../../core/widgets/ui_kit.dart';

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
        children: const [
          _HeroSection(),
          _ValuesSection(),
          _BenefitsSection(),
          _FeaturesSection(),
          _StepsSection(),
          _CTASection(),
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
      eyebrow: 'Welcome to Philoxenic',
      title: 'Innovative. Reliable.',
      accentLine: 'Human-Centered.',
      heightFactor: 0.9,
      subtitle:
          'Philoxenic is a South African IT company dedicated to creating powerful, user-friendly software solutions for businesses and individuals. Our approach blends cutting-edge technology with the warmth, generosity, and integrity reflected in our name.',
      trailing: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          PxButton(
            text: 'Get Started',
            onPressed: () => context.goNamed('contact'),
          ).animate().fadeIn(duration: PxMotion.base, delay: 500.ms).scale(),
          const SizedBox(width: 16),
          PxButton(
            text: 'Explore Products',
            primary: false,
            onPressed: () => context.goNamed('products'),
          ).animate().fadeIn(duration: PxMotion.base, delay: 600.ms).scale(),
        ],
      ),
    );
  }
}

class _ValuesSection extends StatelessWidget {
  const _ValuesSection();

  static const _values = ['Integrity', 'Creativity', 'Reliability', 'Hospitality', 'Social Responsibility'];

  @override
  Widget build(BuildContext context) {
    return PxSection(
      child: Column(
        children: [
          const PxEyebrow('Our Values'),
          const SizedBox(height: 40),
          Wrap(
            spacing: 48,
            runSpacing: 24,
            alignment: WrapAlignment.center,
            children: _values
                .map((v) => Text(v, style: TextStyle(color: PxColors.faintText, fontSize: 18, fontWeight: FontWeight.w500)))
                .toList(),
          ).animate().fadeIn(duration: PxMotion.base, delay: 150.ms),
        ],
      ),
    );
  }
}

class _BenefitsSection extends StatelessWidget {
  const _BenefitsSection();

  static const _benefits = [
    (Icons.trending_up, 'Client-focused Approach', 'Putting the client\u2019s needs first and delivering tailored solutions that create real value.'),
    (Icons.attach_money, 'Ethical & Sustainable Practices', 'Acting with integrity while making socially and environmentally responsible decisions.'),
    (Icons.auto_awesome, 'Empowering Technology + People', 'Using technology to drive results while supporting people\u2019s growth and success.'),
  ];

  @override
  Widget build(BuildContext context) {
    return PxSection(
      background: PxColors.surface,
      child: Column(
        children: [
          const PxEyebrow('Benefits'),
          const SizedBox(height: 28),
          Text(
            'Why Choose Us?',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.displayMedium?.copyWith(fontWeight: FontWeight.w700, color: Colors.white),
          ),
          const SizedBox(height: 64),
          LayoutBuilder(builder: (context, constraints) {
            final wide = constraints.maxWidth > 900;
            return Wrap(
              spacing: 32,
              runSpacing: 32,
              children: _benefits.asMap().entries.map((e) {
                final (icon, title, desc) = e.value;
                return SizedBox(
                  width: wide ? (constraints.maxWidth - 64) / 3 : double.infinity,
                  child: GlassCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        PxIconBadge(icon),
                        const SizedBox(height: 24),
                        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white)),
                        const SizedBox(height: 12),
                        Text(desc, style: TextStyle(fontSize: 14, color: PxColors.mutedText, height: 1.6)),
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

class _FeaturesSection extends StatelessWidget {
  const _FeaturesSection();

  static const _features = [
    (Icons.code_rounded, 'Custom Software Development', 'We design and build tailored software solutions engineered to meet unique business needs, enhance workflows, and drive long-term growth.'),
    (Icons.language_rounded, 'Web Application Development', 'Modern, fast, secure, and responsive web apps that deliver seamless user experiences across all devices.'),
    (Icons.phone_iphone_rounded, 'Mobile Application Development', 'Intuitive and scalable Android and iOS mobile applications that keep users engaged and connected.'),
    (Icons.settings_suggest_outlined, 'Business Systems & Automation', 'Improve efficiency and reduce manual work with bespoke systems and automated workflows that simplify operations.'),
    (Icons.brush_outlined, 'UI/UX Design', 'Human-centered design that ensures your product is visually engaging, intuitive, and easy to use.'),
    (Icons.support_agent_outlined, 'IT Consulting & Support', 'Expert guidance to help you make the right technology decisions\u2014plus ongoing support to keep your systems running smoothly.'),
  ];

  @override
  Widget build(BuildContext context) {
    return PxSection(
      child: Column(
        children: [
          const PxEyebrow('Features'),
          const SizedBox(height: 28),
          Text(
            'What Our Solutions Can Do For You',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.displayMedium?.copyWith(fontWeight: FontWeight.w700, color: Colors.white),
          ),
          const SizedBox(height: 64),
          ..._features.asMap().entries.map((e) {
            final (icon, title, desc) = e.value;
            return Padding(
              padding: const EdgeInsets.only(bottom: 48),
              child: _FeatureRow(icon: icon, title: title, description: desc, isReversed: e.key.isOdd),
            );
          }),
        ],
      ),
    );
  }
}

class _FeatureRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final bool isReversed;

  const _FeatureRow({required this.icon, required this.title, required this.description, required this.isReversed});

  @override
  Widget build(BuildContext context) {
    final content = Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w700, color: Colors.white)),
          const SizedBox(height: 16),
          Text(description, style: TextStyle(fontSize: 16, color: PxColors.mutedText, height: 1.6)),
        ],
      ),
    );

    final visual = Expanded(
      child: AspectRatio(
        aspectRatio: 1.6,
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [PxColors.mint.withOpacity(0.16), PxColors.cyan.withOpacity(0.06)]),
            borderRadius: BorderRadius.circular(PxRadius.lg),
            border: Border.all(color: PxColors.mint.withOpacity(0.25)),
          ),
          child: Center(child: Icon(icon, size: 56, color: PxColors.mint.withOpacity(0.7))),
        ),
      ),
    );

    return LayoutBuilder(builder: (context, constraints) {
      if (constraints.maxWidth < 800) {
        return Column(children: [visual, const SizedBox(height: 24), content]);
      }
      return Row(
        children: isReversed ? [visual, const SizedBox(width: 64), content] : [content, const SizedBox(width: 64), visual],
      );
    }).animate().fadeIn(duration: PxMotion.base).slideX(begin: isReversed ? 0.15 : -0.15, end: 0);
  }
}

class _StepsSection extends StatelessWidget {
  const _StepsSection();

  static const _steps = [
    ('Purpose', 'We go beyond software, focusing on sustainability, ethics, and meaningful community impact\u2014not just financial success.'),
    ('Potential', 'We create innovative, user-focused software that combines advanced technology and strategic thinking to deliver high-performance, human-centered digital solutions.'),
    ('Destiny', 'Philoxenic aims to grow locally and globally by delivering innovative, responsible technology that empowers people and businesses while driving positive change.'),
  ];

  @override
  Widget build(BuildContext context) {
    return PxSection(
      background: PxColors.surface,
      child: Column(
        children: [
          const PxEyebrow('3 Simple Reasons'),
          const SizedBox(height: 28),
          Text(
            'Why We Are Here',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.displayMedium?.copyWith(fontWeight: FontWeight.w700, color: Colors.white),
          ),
          const SizedBox(height: 64),
          ..._steps.asMap().entries.map((e) => _StepItem(
                number: '0${e.key + 1}',
                title: e.value.$1,
                description: e.value.$2,
                delay: e.key * 200,
              )),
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

  const _StepItem({required this.number, required this.title, required this.description, required this.delay});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 48),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PxGradientText(
            number,
            style: const TextStyle(fontSize: 64, fontWeight: FontWeight.w900),
          ),
          const SizedBox(width: 32),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 8),
                Text(title, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w700, color: Colors.white)),
                const SizedBox(height: 12),
                Text(description, style: TextStyle(fontSize: 16, color: PxColors.mutedText, height: 1.6)),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: PxMotion.base, delay: Duration(milliseconds: delay)).slideX(begin: -0.15, end: 0);
  }
}

class _CTASection extends StatelessWidget {
  const _CTASection();

  @override
  Widget build(BuildContext context) {
    return PxSection(
      background: PxColors.surfaceAlt,
      child: Column(
        children: [
          Text(
            'Ready To Optimize Your Business Operations?',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.displayMedium?.copyWith(fontWeight: FontWeight.w700, color: Colors.white),
          ).animate().fadeIn(duration: PxMotion.base),
          const SizedBox(height: 24),
          Text(
            'Contact us today for a personalized consultation and see how our solutions can help your business.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(color: PxColors.mutedText),
          ).animate().fadeIn(duration: PxMotion.base, delay: 200.ms),
          const SizedBox(height: 48),
          PxButton(
            text: 'Contact Us',
            icon: Icons.arrow_forward_rounded,
            onPressed: () => context.goNamed('contact'),
          ).animate().fadeIn(duration: PxMotion.base, delay: 400.ms).scale(),
        ],
      ),
    );
  }
}
