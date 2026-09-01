import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:philoxenic_web/core/design_system/design_tokens.dart';
import 'package:philoxenic_web/core/widgets/ui_kit.dart';
import 'package:philoxenic_web/core/widgets/global_footer.dart';

/// -----------------------------------------------------------------------
/// PRODUCT DATA
/// -----------------------------------------------------------------------
/// One place to edit when a product ships, gets a new logo, or changes
/// status — the card layout below never needs to change.
///
/// NOTE: I don't have real Matoho artwork or a written SAX brief, so
/// those two lean on generated marks / placeholder copy. Swap
/// `logoAsset`/`description` for the real thing whenever you have it —
/// everything else (layout, animation, chips) is already wired up.
class ProductInfo {
  final String name;
  final String tagline;
  final String description;
  final String status;
  final Color accent;
  final List<String> features;
  final String? logoAsset;
  final IconData fallbackIcon;
  final List<String> screenshots;
  final String? url;

  const ProductInfo({
    required this.name,
    required this.tagline,
    required this.description,
    required this.status,
    required this.accent,
    required this.features,
    this.logoAsset,
    required this.fallbackIcon,
    this.screenshots = const [],
    this.url,
  });
}

const _products = [
  ProductInfo(
    name: 'Sparche',
    tagline: 'Shop smarter. Spend on purpose.',
    description:
        'A shopping and budgeting companion that turns everyday spending into a clear, visual plan — built as a native cross-platform Flutter app with a custom animated experience from onboarding to checkout. Get it on Goole Play or App Store.',
    status: 'Available for download',
    accent: PxColors.violet,
    features: [
      'Budget tracking',
      'Shopping list sync',
      'Spend insights',
      'Animated onboarding',
    ],
    logoAsset: 'assets/images/sparche_2.png',
    fallbackIcon: Icons.account_balance_wallet_outlined,
  ),
  ProductInfo(
    name: 'Matoho',
    tagline: 'Community-driven yellow pages.',
    description:
        'Bridging the gap between unemployent and self-employment. Connecting people to individuals or companies.',
    status: 'In active development',
    accent: Color.fromARGB(255, 59, 216, 90),
    features: [
      'Local-first SQLite storage',
      'Profile Screaning',
      'Reviews & Rating',
      'In-app Chat',
    ],
    fallbackIcon: Icons.shield_moon_outlined,
  ),
  ProductInfo(
    name: 'SAX',
    tagline: 'A focused tool, built the Philoxenic way.',
    description:
        'The newest addition to the Philoxenic product suite — details are still being finalised, but it follows the same principles as everything else we ship: clean architecture, a considered interface, and software that respects the people using it.',
    status: 'Mobile app coming soon',
    accent: Color.fromARGB(255, 255, 255, 255),
    features: [
      'Cross-platform build',
      'Clean architecture',
      'Considered UX',
    ],
    logoAsset: 'assets/images/sax.png',
    fallbackIcon: Icons.bolt_outlined,
  ),
  ProductInfo(
    name: 'Wylder Production',
    tagline: 'Cinematic stories for brands, music, and creators.',
    description:
        'A full-service video and content production studio based in South Africa. We built their web presence to match the same standard of craft they bring to every shoot — clean, fast, and content-first.',
    status: 'Live website',
    accent: Color.fromARGB(255, 255, 140, 66),
    features: [
      'Video production',
      'Photography',
      'Live streaming',
      'Event coverage',
    ],
    fallbackIcon: Icons.videocam_outlined,
    url: 'https://wylderproduction.co.za/',
  ),
  ProductInfo(
    name: 'Allos Connect',
    tagline: 'Multimedia stories, strategically told.',
    description:
        'A Pretoria-based multimedia creative firm offering photography, videography, and live-streaming solutions for growth-focused brands. Their site was built to showcase that portfolio with a fast, modern front end.',
    status: 'Live website',
    accent: Color.fromARGB(255, 66, 189, 255),
    features: [
      'Video & photo production',
      'Live streaming',
      'Brand storytelling',
      'Digital marketing',
    ],
    fallbackIcon: Icons.camera_alt_outlined,
    url: 'https://allosconnect.co.za/',
  ),
  ProductInfo(
    name: 'Sparche.app',
    tagline: 'One wallet for every loyalty card you carry.',
    description:
        'The marketing site for Sparche — introducing the app that unifies, simplifies, and transforms how people interact with daily loyalty frameworks, consolidating physical cards into a single, high-performance mobile wallet.',
    status: 'Live website',
    accent: PxColors.violet,
    features: [
      'Digital loyalty wallet',
      'Card consolidation',
      'Retail-ready',
      'Marketing site',
    ],
    fallbackIcon: Icons.language_outlined,
    url: 'https://sparche.app/',
  ),
];

/// -----------------------------------------------------------------------
/// VIEW
/// -----------------------------------------------------------------------

class ProductsView extends StatelessWidget {
  const ProductsView({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const _HeroSection(),
          const _ProductsSection(),
          const _HowWeBuildSection(),
          const _CTASection(),
          const GlobalFooter(),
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
      eyebrow: 'Products',
      title: 'Software we build,',
      accentLine: 'ship, and stand behind.',
      subtitle:
          'Every product below is a real, working Flutter application — not a mockup. Here\'s what the Philoxenic team is currently building and launching.',
      heightFactor: 0.62,
    );
  }
}

class _ProductsSection extends StatelessWidget {
  const _ProductsSection();

  @override
  Widget build(BuildContext context) {
    return PxSection(
      background: PxColors.surface,
      child: Column(
        children: [
          const PxEyebrow('Our Product Suite'),
          const SizedBox(height: 28),
          Text(
            'From Idea to App Store',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
          ),
          const SizedBox(height: 64),
          ...List.generate(_products.length, (i) {
            final reversed = i.isOdd;
            return Padding(
              padding: const EdgeInsets.only(bottom: 40),
              child: _ProductCard(product: _products[i], reversed: reversed, delay: i * 150),
            );
          }),
        ],
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final ProductInfo product;
  final bool reversed;
  final int delay;

  const _ProductCard({required this.product, required this.reversed, required this.delay});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      accent: product.accent,
      padding: const EdgeInsets.all(0),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final narrow = constraints.maxWidth < 880;
          final visual = _ProductVisual(product: product);
          final info = _ProductInfoBlock(product: product);

          return Padding(
            padding: const EdgeInsets.all(40),
            child: narrow
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [visual, const SizedBox(height: 32), info],
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: reversed
                        ? [
                            Expanded(flex: 5, child: info),
                            const SizedBox(width: 48),
                            Expanded(flex: 4, child: visual),
                          ]
                        : [
                            Expanded(flex: 4, child: visual),
                            const SizedBox(width: 48),
                            Expanded(flex: 5, child: info),
                          ],
                  ),
          );
        },
      ),
    ).animate().fadeIn(duration: PxMotion.base, delay: Duration(milliseconds: delay)).slideY(begin: 0.12, end: 0);
  }
}

/// Visual side of a product card: real logo on a brand-tinted panel.
class _ProductVisual extends StatelessWidget {
  final ProductInfo product;
  const _ProductVisual({required this.product});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.1,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(PxRadius.md),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [product.accent.withOpacity(0.22), product.accent.withOpacity(0.04)],
          ),
          border: Border.all(color: product.accent.withOpacity(0.25)),
        ),
        child: Center(
          child: product.logoAsset != null
              ? PxLogoTile(
                  assetPath: product.logoAsset!,
                  fallbackInitials: product.name.substring(0, 1),
                  size: 140,
                  inset: const EdgeInsets.all(24),
                )
              : PxIconBadge(product.fallbackIcon, color: product.accent, size: 96),
        ),
      ),
    );
  }
}

class _ProductInfoBlock extends StatelessWidget {
  final ProductInfo product;
  const _ProductInfoBlock({required this.product});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              product.name,
              style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w800, color: Colors.white),
            ),
            const SizedBox(width: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: product.accent.withOpacity(0.12),
                borderRadius: BorderRadius.circular(PxRadius.pill),
              ),
              child: Text(
                product.status,
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: product.accent),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          product.tagline,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: product.accent),
        ),
        const SizedBox(height: 16),
        Text(
          product.description,
          style: TextStyle(fontSize: 15, color: PxColors.mutedText, height: 1.7),
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: product.features.map((f) => PxChip(f, color: product.accent)).toList(),
        ),
        if (product.url != null) ...[
          const SizedBox(height: 24),
          PxButton(
            text: 'Visit Website',
            icon: Icons.open_in_new_rounded,
            onPressed: () => launchUrl(
              Uri.parse(product.url!),
              mode: LaunchMode.externalApplication,
            ),
          ),
        ],
      ],
    );
  }
}

class _HowWeBuildSection extends StatelessWidget {
  const _HowWeBuildSection();

  static const _principles = [
    (
      Icons.architecture_outlined,
      'Clean Architecture',
      'Every app follows a structured MVVM pattern, keeping business logic separate from UI so features can evolve without breaking the rest of the app.',
    ),
    (
      Icons.storage_outlined,
      'Local-First Data',
      'Where it matters, we design around offline-capable local storage with versioned schema migrations, so an update never costs a user their data.',
    ),
    (
      Icons.devices_other_outlined,
      'One Codebase, Every Platform',
      'Built in Flutter, our products ship to iOS, Android, and the web from a single codebase — without compromising on native feel.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return PxSection(
      child: Column(
        children: [
          const PxEyebrow('How We Build'),
          const SizedBox(height: 28),
          Text(
            'Engineering Principles Behind Every Product',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
          ),
          const SizedBox(height: 64),
          LayoutBuilder(builder: (context, constraints) {
            final wide = constraints.maxWidth > 900;
            final cards = _principles
                .asMap()
                .entries
                .map((e) => SizedBox(
                      width: wide ? (constraints.maxWidth - 64) / 3 : double.infinity,
                      child: GlassCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            PxIconBadge(e.value.$1),
                            const SizedBox(height: 24),
                            Text(
                              e.value.$2,
                              style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700, color: Colors.white),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              e.value.$3,
                              style: TextStyle(fontSize: 14, color: PxColors.mutedText, height: 1.6),
                            ),
                          ],
                        ),
                      ).animate().fadeIn(duration: PxMotion.base, delay: Duration(milliseconds: e.key * 150)).slideY(begin: 0.15, end: 0),
                    ))
                .toList();
            return Wrap(spacing: 32, runSpacing: 32, children: cards);
          }),
        ],
      ),
    );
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
            'Want early access to what we\'re building?',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
          ).animate().fadeIn(duration: PxMotion.base),
          const SizedBox(height: 20),
          Text(
            'Reach out and we\'ll keep you posted as Sparche, Matoho, and SAX move toward launch.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(color: PxColors.mutedText),
          ).animate().fadeIn(duration: PxMotion.base, delay: 150.ms),
          const SizedBox(height: 40),
          PxButton(
            text: 'Contact Us',
            icon: Icons.arrow_forward_rounded,
            onPressed: () => context.goNamed('contact'),
          ).animate().fadeIn(duration: PxMotion.base, delay: 300.ms).scale(),
        ],
      ),
    );
  }
}