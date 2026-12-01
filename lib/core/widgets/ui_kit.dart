import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../design_system/colors.dart';
import '../design_system/spacing.dart';

bool isCompact(BuildContext context) =>
    MediaQuery.sizeOf(context).width < AppBreakpoints.mobile;

/// Full-width page band with a centred, width-limited child.
class PageSection extends StatelessWidget {
  final Widget child;
  final bool tinted;
  final double maxWidth;

  const PageSection({
    super.key,
    required this.child,
    this.tinted = false,
    this.maxWidth = 1160,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: tinted ? AppColors.surfaceAlt : AppColors.background,
      padding: EdgeInsets.symmetric(
        vertical: isCompact(context) ? AppSpacing.xl : AppSpacing.xxl,
        horizontal: AppSpacing.md,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: child,
        ),
      ),
    );
  }
}

/// Small pill used above headings.
class SectionLabel extends StatelessWidget {
  final String text;

  const SectionLabel(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: AppColors.primarySoft,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Text(
        text.toUpperCase(),
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: AppColors.primary,
          fontSize: 12,
          letterSpacing: 1.6,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

/// Label, title and optional subtitle that open a section.
class SectionHeading extends StatelessWidget {
  final String label;
  final String title;
  final String? subtitle;

  const SectionHeading({
    super.key,
    required this.label,
    required this.title,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final compact = isCompact(context);

    return Column(
      children: [
        SectionLabel(label),
        const SizedBox(height: AppSpacing.sm),
        Text(
          title,
          textAlign: TextAlign.center,
          style: compact ? theme.headlineMedium : theme.displayMedium,
        ),
        if (subtitle != null) ...[
          const SizedBox(height: AppSpacing.sm),
          Text(subtitle!, textAlign: TextAlign.center, style: theme.bodyLarge),
        ],
        SizedBox(height: compact ? AppSpacing.lg : 56),
      ],
    ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.1, end: 0);
  }
}

/// Soft tinted background with a faint grid, shared by every page hero.
class HeroBackground extends StatelessWidget {
  final Widget child;

  /// Share of the viewport height the hero fills at least.
  final double minHeightFactor;

  const HeroBackground({
    super.key,
    required this.child,
    this.minHeightFactor = 0.6,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment.topRight,
                radius: 1.2,
                colors: [AppColors.secondarySoft, AppColors.background],
              ),
            ),
          ),
        ),
        const Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment.bottomLeft,
                radius: 1.0,
                colors: [AppColors.primarySoft, Color(0x00E7F6EE)],
              ),
            ),
          ),
        ),
        Positioned.fill(child: CustomPaint(painter: _GridPainter())),
        ConstrainedBox(
          constraints: BoxConstraints(
            minWidth: double.infinity,
            minHeight: MediaQuery.sizeOf(context).height * minHeightFactor,
          ),
          child: Center(
            heightFactor: 1,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 960),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.xl,
                ),
                child: child,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.secondary.withValues(alpha: 0.05)
      ..strokeWidth = 1;

    for (double i = 0; i < size.width; i += 48) {
      canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint);
    }
    for (double i = 0; i < size.height; i += 48) {
      canvas.drawLine(Offset(0, i), Offset(size.width, i), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Standard hero used by the inner pages.
class PageHero extends StatelessWidget {
  final String label;
  final String title;
  final List<String> paragraphs;

  const PageHero({
    super.key,
    required this.label,
    required this.title,
    required this.paragraphs,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return HeroBackground(
      child: Column(
        children: [
          SectionLabel(label).animate().fadeIn(duration: 600.ms).scale(),
          const SizedBox(height: AppSpacing.md),
          Text(
            title,
            textAlign: TextAlign.center,
            style: isCompact(context) ? theme.displaySmall : theme.displayLarge,
          ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.3, end: 0),
          for (final paragraph in paragraphs) ...[
            const SizedBox(height: AppSpacing.md),
            Text(
              paragraph,
              textAlign: TextAlign.center,
              style: theme.bodyLarge,
            ).animate().fadeIn(duration: 600.ms, delay: 200.ms),
          ],
        ],
      ),
    );
  }
}

class GradientText extends StatelessWidget {
  final String text;
  final TextStyle? style;

  const GradientText(this.text, {super.key, this.style});

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (bounds) => AppColors.brandGradient.createShader(bounds),
      child: Text(text, textAlign: TextAlign.center, style: style),
    );
  }
}

/// White card with a hairline border that lifts on hover.
class HoverCard extends StatefulWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color accent;

  const HoverCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(32),
    this.accent = AppColors.primary,
  });

  @override
  State<HoverCard> createState() => _HoverCardState();
}

class _HoverCardState extends State<HoverCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        transform: Matrix4.translationValues(0, _isHovered ? -6 : 0, 0),
        padding: widget.padding,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(
            color: _isHovered
                ? widget.accent.withValues(alpha: 0.45)
                : AppColors.border,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.textPrimary
                  .withValues(alpha: _isHovered ? 0.10 : 0.04),
              blurRadius: _isHovered ? 32 : 16,
              offset: Offset(0, _isHovered ? 16 : 6),
            ),
          ],
        ),
        child: widget.child,
      ),
    );
  }
}

class IconBadge extends StatelessWidget {
  final IconData icon;
  final Color color;
  final double size;

  const IconBadge(
    this.icon, {
    super.key,
    this.color = AppColors.primary,
    this.size = 28,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(size * 0.45),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Icon(icon, size: size, color: color),
    );
  }
}

/// Equal-height rows of cards that size to their content. Drops to two columns
/// and then one as the available width shrinks.
class ResponsiveGrid extends StatelessWidget {
  final List<Widget> children;
  final int columns;
  final double spacing;

  const ResponsiveGrid({
    super.key,
    required this.children,
    this.columns = 3,
    this.spacing = AppSpacing.md,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final count = width < 560
            ? 1
            : width < 860
                ? columns.clamp(1, 2)
                : columns;

        return Column(
          children: [
            for (var start = 0; start < children.length; start += count) ...[
              if (start > 0) SizedBox(height: spacing),
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (var i = start; i < start + count; i++) ...[
                      if (i > start) SizedBox(width: spacing),
                      Expanded(
                        child: i < children.length
                            ? children[i]
                            : const SizedBox.shrink(),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}

/// Headline figure with a caption.
class StatItem extends StatelessWidget {
  final String value;
  final String label;

  const StatItem({super.key, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GradientText(
          value,
          style: Theme.of(context).textTheme.displayMedium,
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(color: AppColors.textMuted, fontSize: 15),
        ),
      ],
    );
  }
}

/// Gradient panel that closes a page with a call to action.
class CtaPanel extends StatelessWidget {
  final String title;
  final String message;
  final String buttonText;
  final VoidCallback onPressed;

  const CtaPanel({
    super.key,
    required this.title,
    required this.message,
    required this.buttonText,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final compact = isCompact(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: compact ? AppSpacing.md : AppSpacing.xl,
        vertical: compact ? AppSpacing.lg : AppSpacing.xl,
      ),
      decoration: BoxDecoration(
        gradient: AppColors.brandGradient,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        boxShadow: [
          BoxShadow(
            color: AppColors.secondary.withValues(alpha: 0.22),
            blurRadius: 40,
            offset: const Offset(0, 20),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: (compact ? theme.headlineMedium : theme.displaySmall)
                ?.copyWith(color: Colors.white),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            message,
            textAlign: TextAlign.center,
            style: theme.bodyLarge?.copyWith(color: Colors.white),
          ),
          const SizedBox(height: AppSpacing.md + AppSpacing.xs),
          FilledButton(
            onPressed: onPressed,
            style: FilledButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: AppColors.primary,
            ),
            child: Text(buttonText),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.1, end: 0);
  }
}
