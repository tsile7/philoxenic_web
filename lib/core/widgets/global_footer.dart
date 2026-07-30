import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:philoxenic_web/core/design_system/colors.dart';
import 'ui_kit.dart';

class GlobalFooter extends StatelessWidget {
  const GlobalFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.surfaceAlt, Colors.black],
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: isMobile ? 40 : 80,
          horizontal: 24,
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (isMobile) _buildMobileFooter(context) else _buildDesktopFooter(context),
                const SizedBox(height: 48),
                const Divider(color: Colors.white12),
                const SizedBox(height: 24),
                _buildCopyright(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDesktopFooter(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 2, child: _buildBrandSection()),
        const SizedBox(width: 80),
        Expanded(
          child: _buildLinksSection(context, 'Pages', {
            'About': '/about',
            'Products': '/products',
            'Security': '/security',
          }),
        ),
        Expanded(
          child: _buildLinksSection(
            context,
            'Resources',
            {'Contact': '/contact'},
            // These don't have pages yet - shown, but disabled, instead of
            // silently doing nothing when tapped like the old plain Text did.
            comingSoon: const ['Support', 'Documentation'],
          ),
        ),
      ],
    );
  }

  Widget _buildMobileFooter(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildBrandSection(),
        const SizedBox(height: 32),
        _buildLinksSection(context, 'Pages', {
          'About': '/about',
          'Products': '/products',
          'Security': '/security',
        }),
        const SizedBox(height: 24),
        _buildLinksSection(
          context,
          'Resources',
          {'Contact': '/contact'},
          comingSoon: const ['Support', 'Documentation'],
        ),
      ],
    );
  }

  Widget _buildBrandSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const PxBrandMark(),
        const SizedBox(height: 16),
        const Text(
          'Making Life Easier For The Next Person',
          style: TextStyle(
            color: Colors.white54,
            fontSize: 14,
            height: 1.6,
            fontStyle: FontStyle.italic,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Creating powerful, user-friendly software solutions for businesses and individuals.',
          style: TextStyle(color: Colors.white70, height: 1.6),
        ),
        const SizedBox(height: 24),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildSocialIcon(Icons.language),
            const SizedBox(width: 12),
            _buildSocialIcon(Icons.email_outlined),
            const SizedBox(width: 12),
            _buildSocialIcon(Icons.phone_outlined),
          ],
        ),
      ],
    );
  }

  Widget _buildSocialIcon(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white24),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(icon, color: Colors.white70, size: 20),
    );
  }

  /// [links] maps a visible label to a real route. Anything in
  /// [comingSoon] renders muted and non-interactive instead of looking
  /// clickable and doing nothing, which is what the previous plain `Text`
  /// links did for every single item here.
  Widget _buildLinksSection(
    BuildContext context,
    String title,
    Map<String, String> links, {
    List<String> comingSoon = const [],
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 16),
        ...links.entries.map((e) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: InkWell(
                onTap: () => context.go(e.value),
                mouseCursor: SystemMouseCursors.click,
                child: Text(
                  e.key,
                  style: const TextStyle(color: Colors.white54, fontSize: 14, height: 1.6),
                ),
              ),
            )),
        ...comingSoon.map((label) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(
                label,
                style: const TextStyle(color: Colors.white24, fontSize: 14, height: 1.6),
              ),
            )),
      ],
    );
  }

  Widget _buildCopyright() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          '\u00a9 ${DateTime.now().year} Philoxenic. All rights reserved.',
          style: const TextStyle(color: Colors.white38, fontSize: 13),
        ),
      ],
    );
  }
}
