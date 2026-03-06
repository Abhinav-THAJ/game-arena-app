import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Reusable glowing neon button with shimmer animation
class NeonButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  final List<Color> gradientColors;
  final double? width;
  final double height;
  final IconData? icon;
  final double fontSize;
  final bool outlined;

  const NeonButton({
    super.key,
    required this.label,
    required this.onTap,
    this.gradientColors = const [AppColors.primary, AppColors.purple],
    this.width,
    this.height = 54,
    this.icon,
    this.fontSize = 15,
    this.outlined = false,
  });

  @override
  State<NeonButton> createState() => _NeonButtonState();
}

class _NeonButtonState extends State<NeonButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _hovered = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            gradient:
                widget.outlined
                    ? null
                    : LinearGradient(colors: widget.gradientColors),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: widget.gradientColors.first.withOpacity(
                _hovered ? 1 : 0.7,
              ),
              width: 1.5,
            ),
            boxShadow:
                _hovered
                    ? [
                      BoxShadow(
                        color: widget.gradientColors.first.withOpacity(0.5),
                        blurRadius: 24,
                        spreadRadius: 2,
                      ),
                    ]
                    : [
                      BoxShadow(
                        color: widget.gradientColors.first.withOpacity(0.2),
                        blurRadius: 10,
                      ),
                    ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.icon != null) ...[
                const SizedBox(width: 16),
                Icon(
                  widget.icon,
                  color:
                      widget.outlined
                          ? widget.gradientColors.first
                          : AppColors.bgDark,
                  size: 18,
                ),
                const SizedBox(width: 8),
              ] else
                const SizedBox(width: 20),
              Text(
                widget.label,
                style: TextStyle(
                  color:
                      widget.outlined
                          ? widget.gradientColors.first
                          : AppColors.bgDark,
                  fontSize: widget.fontSize,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(width: 20),
            ],
          ),
        ),
      ),
    );
  }
}

/// Neon glow card container
class NeonCard extends StatefulWidget {
  final Widget child;
  final Color glowColor;
  final EdgeInsetsGeometry? padding;
  final double borderRadius;
  final VoidCallback? onTap;
  final double glowIntensity;

  const NeonCard({
    super.key,
    required this.child,
    this.glowColor = AppColors.primary,
    this.padding,
    this.borderRadius = 20,
    this.onTap,
    this.glowIntensity = 0.3,
  });

  @override
  State<NeonCard> createState() => _NeonCardState();
}

class _NeonCardState extends State<NeonCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: widget.padding ?? const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.bgCard,
            borderRadius: BorderRadius.circular(widget.borderRadius),
            border: Border.all(
              color:
                  _hovered
                      ? widget.glowColor.withOpacity(0.8)
                      : AppColors.border,
              width: _hovered ? 1.5 : 1,
            ),
            boxShadow: [
              BoxShadow(
                color: widget.glowColor.withOpacity(
                  _hovered ? 0.25 : widget.glowIntensity * 0.3,
                ),
                blurRadius: _hovered ? 32 : 12,
                spreadRadius: _hovered ? 2 : 0,
              ),
            ],
          ),
          child: widget.child,
        ),
      ),
    );
  }
}

/// Gradient Text
class GradientText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final List<Color> colors;
  final TextAlign? textAlign;

  const GradientText(
    this.text, {
    super.key,
    this.style,
    this.colors = const [AppColors.primary, AppColors.purple],
    this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback:
          (bounds) => LinearGradient(
            colors: colors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ).createShader(Rect.fromLTWH(0, 0, bounds.width, bounds.height)),
      child: Text(text, style: style, textAlign: textAlign),
    );
  }
}

/// Animated section header
class SectionHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final List<Color> titleColors;

  const SectionHeader({
    super.key,
    required this.title,
    this.subtitle = '',
    this.titleColors = const [AppColors.primary, AppColors.purple],
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 4,
              height: 32,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: titleColors,
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 12),
            GradientText(
              title,
              colors: titleColors,
              style: Theme.of(
                context,
              ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
          ],
        ),
        if (subtitle.isNotEmpty) ...[
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.only(left: 16),
            child: Text(
              subtitle,
              style: Theme.of(
                context,
              ).textTheme.bodyLarge?.copyWith(color: AppColors.textMuted),
            ),
          ),
        ],
      ],
    );
  }
}

/// Glitch text effect widget
class GlitchText extends StatefulWidget {
  final String text;
  final TextStyle? style;

  const GlitchText(this.text, {super.key, this.style});

  @override
  State<GlitchText> createState() => _GlitchTextState();
}

class _GlitchTextState extends State<GlitchText> {
  double _offsetX = 0;
  bool _mounted = true;

  @override
  void initState() {
    super.initState();
    _startGlitch();
  }

  void _startGlitch() async {
    await Future.delayed(const Duration(seconds: 3));
    if (!_mounted || !mounted) return;
    for (int i = 0; i < 3; i++) {
      if (!mounted) return;
      setState(() => _offsetX = (i % 2 == 0) ? 3 : -3);
      await Future.delayed(const Duration(milliseconds: 60));
    }
    if (mounted) setState(() => _offsetX = 0);
    _startGlitch();
  }

  @override
  void dispose() {
    _mounted = false;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Transform.translate(
          offset: Offset(_offsetX * 0.5, 0),
          child: Text(
            widget.text,
            style: widget.style?.copyWith(
              color: AppColors.secondary.withOpacity(0.7),
            ),
          ),
        ),
        Transform.translate(
          offset: Offset(-_offsetX * 0.5, 0),
          child: Text(
            widget.text,
            style: widget.style?.copyWith(
              color: AppColors.primary.withOpacity(0.7),
            ),
          ),
        ),
        Text(widget.text, style: widget.style),
      ],
    );
  }
}

/// Scanlines overlay painter
class ScanlinesOverlay extends StatelessWidget {
  final Widget child;
  final double opacity;

  const ScanlinesOverlay({super.key, required this.child, this.opacity = 0.04});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        Positioned.fill(
          child: IgnorePointer(
            child: CustomPaint(painter: _ScanlinesPainter(opacity: opacity)),
          ),
        ),
      ],
    );
  }
}

class _ScanlinesPainter extends CustomPainter {
  final double opacity;
  _ScanlinesPainter({required this.opacity});

  @override
  void paint(Canvas canvas, Size size) {
    final paint =
        Paint()
          ..color = Colors.black.withOpacity(opacity)
          ..strokeWidth = 1;
    for (double y = 0; y < size.height; y += 4) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(_ScanlinesPainter oldDelegate) => false;
}

/// Animated stat counter widget
class AnimatedStatCard extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;
  final Color color;

  const AnimatedStatCard({
    super.key,
    required this.value,
    required this.label,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return NeonCard(
      glowColor: color,
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 8),
          GradientText(
            value,
            colors: [color, color.withOpacity(0.6)],
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.textMuted,
              fontSize: 12,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
