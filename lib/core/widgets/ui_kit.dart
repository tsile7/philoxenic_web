import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:philoxenic_web/core/design_system/design_tokens.dart';

/// ---------------------------------------------------------------------
/// BACKGROUND
/// ---------------------------------------------------------------------

/// Replaces the old flat `RadialGradient + _GridPainter` hero background
/// with a layered "aurora" backdrop: soft colour blooms, a faint schematic
/// grid, and a hairline horizon — the futuristic-but-clean look running
/// through every page.
class AuroraBackdrop extends StatelessWidget {
  final Widget child;
  final double height;
  final bool dense;

  const AuroraBackdrop({
    super.key,
    required this.child,
    this.height = double.infinity,
    this.dense = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Container(color: PxColors.void_),
          Positioned(
            top: -180,
            right: -120,
            child: _Bloom(color: PxColors.mint.withOpacity(0.16), size: 480),
          ),
          Positioned(
            top: -60,
            left: -160,
            child: _Bloom(color: PxColors.violet.withOpacity(0.14), size: 420),
          ),
          Positioned(
            bottom: -220,
            right: -80,
            child: _Bloom(color: PxColors.cyan.withOpacity(0.10), size: 520),
          ),
          Opacity(
            opacity: dense ? 0.06 : 0.035,
            child: CustomPaint(painter: _SchematicGridPainter()),
          ),
          child,
        ],
      ),
    );
  }
}

class _Bloom extends StatelessWidget {
  final Color color;
  final double size;
  const _Bloom({required this.color, required this.size});

  @override
  Widget build(BuildContext context) {
    return ImageFiltered(
      imageFilter: ImageFilter.blur(sigmaX: 90, sigmaY: 90),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      ),
    );
  }
}

class _SchematicGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final line = Paint()
      ..color = PxColors.cyan
      ..strokeWidth = 1;
    const step = 56.0;
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), line);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), line);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// ---------------------------------------------------------------------
/// LAYOUT PRIMITIVES
/// ---------------------------------------------------------------------

/// Consistent section wrapper: max width, horizontal padding, vertical
/// rhythm, alternating band colour. Replaces the repeated
/// `Container(padding..., color..., child: Center(child: ConstrainedBox(...)))`
/// boilerplate found on every page.
class PxSection extends StatelessWidget {
  final Widget child;
  final Color? background;
  final double maxWidth;
  final EdgeInsets padding;

  const PxSection({
    super.key,
    required this.child,
    this.background,
    this.maxWidth = PxSpace.maxContent,
    this.padding = const EdgeInsets.symmetric(vertical: 112, horizontal: 24),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: background,
      padding: padding,
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: child,
        ),
      ),
    );
  }
}

/// Small pill label used at the top of every section ("PRODUCTS",
/// "PLATFORM", etc). One implementation instead of six copies.
class PxEyebrow extends StatelessWidget {
  final String text;
  final Color color;

  const PxEyebrow(this.text, {super.key, this.color = PxColors.mint});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        border: Border.all(color: color.withOpacity(0.35)),
        borderRadius: BorderRadius.circular(PxRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 8),
          Text(
            text.toUpperCase(),
            style: TextStyle(
              color: color,
              fontSize: 12,
              letterSpacing: 2,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: PxMotion.base).scale(begin: const Offset(0.9, 0.9));
  }
}

/// Gradient headline text, e.g. the hero title accent line.
class PxGradientText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final TextAlign align;
  final Gradient gradient;

  const PxGradientText(
    this.text, {
    super.key,
    this.style,
    this.align = TextAlign.center,
    this.gradient = PxColors.brandGradient,
  });

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (bounds) => gradient.createShader(bounds),
      child: Text(
        text,
        textAlign: align,
        style: (style ?? const TextStyle()).copyWith(color: Colors.white),
      ),
    );
  }
}

/// Standard hero shell: eyebrow + title + gradient line + subtitle, on the
/// aurora backdrop. Used by every page's `_HeroSection`.
class PxHero extends StatelessWidget {
  final String eyebrow;
  final String title;
  final String? accentLine;
  final String subtitle;
  final double heightFactor;
  final Widget? trailing;
  final Widget? leadingIcon;

  const PxHero({
    super.key,
    required this.eyebrow,
    required this.title,
    this.accentLine,
    required this.subtitle,
    this.heightFactor = 0.72,
    this.trailing,
    this.leadingIcon,
  });

  @override
  Widget build(BuildContext context) {
    return AuroraBackdrop(
      height: MediaQuery.of(context).size.height * heightFactor,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: PxSpace.maxContent),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (leadingIcon != null) ...[leadingIcon!, const SizedBox(height: 40)],
                PxEyebrow(eyebrow),
                const SizedBox(height: 28),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        height: 1.1,
                      ),
                ).animate().fadeIn(duration: PxMotion.base).slideY(begin: 0.25, end: 0),
                if (accentLine != null) ...[
                  const SizedBox(height: 8),
                  PxGradientText(
                    accentLine!,
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                          height: 1.1,
                        ),
                  ).animate().fadeIn(duration: PxMotion.base, delay: 150.ms).slideY(begin: 0.25, end: 0),
                ],
                const SizedBox(height: 28),
                Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: PxColors.mutedText,
                        height: 1.6,
                      ),
                ).animate().fadeIn(duration: PxMotion.base, delay: 300.ms).slideY(begin: 0.2, end: 0),
                if (trailing != null) ...[const SizedBox(height: 40), trailing!],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// ---------------------------------------------------------------------
/// CARDS
/// ---------------------------------------------------------------------

/// Glass-panel card with a hover lift + glow border. Used everywhere a
/// bordered card previously hand-rolled its own hover state.
class GlassCard extends StatefulWidget {
  final Widget child;
  final Color accent;
  final EdgeInsets padding;
  final BorderRadius? radius;
  final VoidCallback? onTap;

  const GlassCard({
    super.key,
    required this.child,
    this.accent = PxColors.mint,
    this.padding = const EdgeInsets.all(32),
    this.radius,
    this.onTap,
  });

  @override
  State<GlassCard> createState() => _GlassCardState();
}

class _GlassCardState extends State<GlassCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final radius = widget.radius ?? BorderRadius.circular(PxRadius.lg);
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: PxMotion.fast,
          curve: PxMotion.ease,
          transform: Matrix4.identity()..translate(0.0, _hovered ? -6.0 : 0.0),
          padding: widget.padding,
          decoration: BoxDecoration(
            color: PxColors.glass(_hovered ? 0.05 : 0.03),
            borderRadius: radius,
            border: Border.all(
              color: _hovered ? widget.accent.withOpacity(0.55) : PxColors.hairline,
              width: 1,
            ),
            boxShadow: _hovered
                ? [
                    BoxShadow(
                      color: widget.accent.withOpacity(0.18),
                      blurRadius: 32,
                      offset: const Offset(0, 16),
                    ),
                  ]
                : [],
          ),
          child: widget.child,
        ),
      ),
    );
  }
}

/// Icon badge used at the top-left of feature/compliance/value cards.
class PxIconBadge extends StatelessWidget {
  final IconData icon;
  final Color color;
  final double size;

  const PxIconBadge(this.icon, {super.key, this.color = PxColors.mint, this.size = 48});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(size * 0.32),
      ),
      child: Icon(icon, color: color, size: size * 0.5),
    );
  }
}

/// A rounded tile that renders a real product logo asset with a graceful
/// fallback (initials) if the asset is missing, so the widget never breaks
/// a build while assets are still being finalised.
class PxLogoTile extends StatelessWidget {
  final String assetPath;
  final String fallbackInitials;
  final double size;
  final Color background;
  final EdgeInsets inset;

  const PxLogoTile({
    super.key,
    required this.assetPath,
    required this.fallbackInitials,
    this.size = 64,
    this.background = Colors.white,
    this.inset = const EdgeInsets.all(12),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: inset,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(size * 0.28),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.35), blurRadius: 20, offset: const Offset(0, 10)),
        ],
      ),
      child: Image.asset(
        assetPath,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stack) => Center(
          child: Text(
            fallbackInitials,
            style: TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: size * 0.28,
              color: PxColors.void_,
            ),
          ),
        ),
      ),
    );
  }
}

/// Small rounded chip used for feature lists ("Offline-first", "SQLite
/// storage", etc).
class PxChip extends StatelessWidget {
  final String label;
  final Color color;
  const PxChip(this.label, {super.key, this.color = PxColors.mint});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        border: Border.all(color: color.withOpacity(0.3)),
        borderRadius: BorderRadius.circular(PxRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.check_rounded, size: 14, color: color),
          const SizedBox(width: 6),
          Text(label, style: TextStyle(fontSize: 13, color: PxColors.ink, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}

/// The Philoxenic brand mark: the real logo asset on a small rounded tile,
/// with the wordmark next to it. Used by the navbar, mobile drawer, and
/// footer so the brand only has one implementation instead of three copies
/// of a placeholder `Icons.spa_outlined` square.
class PxBrandMark extends StatelessWidget {
  final double size;
  final double wordmarkSize;
  final bool showWordmark;

  const PxBrandMark({
    super.key,
    this.size = 40,
    this.wordmarkSize = 24,
    this.showWordmark = true,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          padding: EdgeInsets.all(size * 0.14),
          decoration: BoxDecoration(
            gradient: PxColors.brandGradient,
            borderRadius: BorderRadius.circular(size * 0.2),
          ),
          child: Image.asset(
            'assets/images/philoxenic_logo_transparent.png',
            fit: BoxFit.contain,
            errorBuilder: (context, error, stack) =>
                Icon(Icons.spa_outlined, color: Colors.white, size: size * 0.6),
          ),
        ),
        if (showWordmark) ...[
          const SizedBox(width: 12),
          Text(
            'Philoxenic',
            style: TextStyle(
              color: Colors.white,
              fontSize: wordmarkSize,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.5,
            ),
          ),
        ],
      ],
    );
  }
}

/// ---------------------------------------------------------------------
/// BUTTONS
/// ---------------------------------------------------------------------

class PxButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;
  final bool primary;
  final IconData? icon;

  const PxButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.primary = true,
    this.icon,
  });

  @override
  State<PxButton> createState() => _PxButtonState();
}

class _PxButtonState extends State<PxButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final bg = widget.primary ? PxColors.mint : Colors.transparent;
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: PxMotion.fast,
        transform: Matrix4.identity()..scale(_hovered ? 1.03 : 1.0),
        child: ElevatedButton(
          onPressed: widget.onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: bg,
            foregroundColor: widget.primary ? Colors.black : Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
            elevation: widget.primary ? 6 : 0,
            shadowColor: widget.primary ? PxColors.mint.withOpacity(0.4) : Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(PxRadius.sm),
              side: BorderSide(
                color: widget.primary ? Colors.transparent : PxColors.hairlineStrong,
                width: 1.4,
              ),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(widget.text, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
              if (widget.icon != null) ...[
                const SizedBox(width: 8),
                Icon(widget.icon, size: 18),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
