import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:philoxenic_web/core/design_system/colors.dart';
import 'ui_kit.dart';

class MobileNavDrawer extends StatelessWidget {
  const MobileNavDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.surfaceAlt,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.all(24),
              child: PxBrandMark(),
            ),
            Divider(height: 1, color: AppColors.hairline),
            const SizedBox(height: 8),
            // const _Item('Platform', '/platform'), // re-enable once /platform is wired into router.dart
            const _Item('About', '/about'),
            const _Item('Products', '/products'),
            const _Item('Security', '/security'),
            // const _Item('Pricing', '/pricing'),
            const _Item('Contact', '/contact'),
          ],
        ),
      ),
    );
  }
}

class _Item extends StatelessWidget {
  final String label;
  final String route;

  const _Item(this.label, this.route);

  @override
  Widget build(BuildContext context) {
    final active = GoRouterState.of(context).uri.path == route;

    return InkWell(
      onTap: () {
        Navigator.pop(context);
        context.go(route);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        decoration: BoxDecoration(
          gradient: active
              ? LinearGradient(
                  colors: [
                    AppColors.mint.withOpacity(0.1),
                    AppColors.cyan.withOpacity(0.1),
                  ],
                )
              : null,
          border: Border(
            left: BorderSide(
              color: active ? AppColors.mint : Colors.transparent,
              width: 3,
            ),
          ),
        ),
        child: Row(
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 16,
                fontWeight: active ? FontWeight.w600 : FontWeight.w500,
                color: active ? AppColors.mint : Colors.white70,
                letterSpacing: 0.3,
              ),
            ),
            if (active) ...[
              const Spacer(),
              const Icon(
                Icons.arrow_forward_ios,
                size: 14,
                color: AppColors.mint,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
