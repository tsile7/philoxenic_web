import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import '../design_system/colors.dart';

const _supportEmail = 'info@philoxenic.co.za';

const _footerRoutes = {
  'About': '/about',
  'Products': '/products',
  'Security': '/security',
  'Contact': '/contact',
  'Documentation': '/products',
};

void _openLink(BuildContext context, String label) {
  if (label == 'Support') {
    launchUrl(Uri.parse('mailto:$_supportEmail'));
    return;
  }
  final route = _footerRoutes[label];
  if (route != null) context.go(route);
}

class GlobalFooter extends StatelessWidget {
  const GlobalFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.surfaceAlt,
        border: Border(top: BorderSide(color: AppColors.border)),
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
                if (isMobile)
                  _buildMobileFooter(context)
                else
                  _buildDesktopFooter(context),
                const SizedBox(height: 48),
                const Divider(),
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
        Expanded(flex: 2, child: _buildBrandSection(context)),
        const SizedBox(width: 80),
        Expanded(
          child: _buildLinksSection(context, 'Pages', [
            'About',
            'Products',
            'Security',
          ]),
        ),
        Expanded(
          child: _buildLinksSection(context, 'Resources', [
            'Contact',
            'Support',
            'Documentation',
          ]),
        ),
      ],
    );
  }

  Widget _buildMobileFooter(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildBrandSection(context),
        const SizedBox(height: 32),
        _buildLinksSection(context, 'Pages', ['About', 'Products', 'Security']),
        const SizedBox(height: 24),
        _buildLinksSection(context, 'Resources', [
          'Contact',
          'Support',
          'Documentation',
        ]),
      ],
    );
  }

  Widget _buildBrandSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image.asset('assets/images/p.png', height: 48, fit: BoxFit.contain),
        const SizedBox(height: 16),
        const Text(
          'Making Life Easier For The Next Person',
          style: TextStyle(
            color: AppColors.textMuted,
            fontSize: 14,
            height: 1.6,
            fontStyle: FontStyle.italic,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Creating powerful, user-friendly software solutions for businesses and individuals.',
          style: TextStyle(color: AppColors.textSecondary, height: 1.6),
        ),
        const SizedBox(height: 24),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildSocialIcon(Icons.language, () => context.go('/')),
            const SizedBox(width: 12),
            _buildSocialIcon(
              Icons.email_outlined,
              () => launchUrl(Uri.parse('mailto:$_supportEmail')),
            ),
            const SizedBox(width: 12),
            _buildSocialIcon(
              Icons.phone_outlined,
              () => context.go('/contact'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSocialIcon(IconData icon, VoidCallback onTap) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.border),
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: AppColors.textSecondary, size: 20),
        ),
      ),
    );
  }

  Widget _buildLinksSection(
    BuildContext context,
    String title,
    List<String> links,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 16),
        ...links.map(
          (link) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: () => _openLink(context, link),
                child: Text(
                  link,
                  style: const TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 14,
                    height: 1.6,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCopyright() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          '© ${DateTime.now().year} Philoxenic. All rights reserved.',
          style: const TextStyle(color: AppColors.textMuted, fontSize: 13),
        ),
      ],
    );
  }
}
