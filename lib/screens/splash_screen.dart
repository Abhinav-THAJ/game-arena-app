import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'main_shell.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _pulse;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1500))..repeat(reverse: true);
    _pulse = Tween<double>(begin: 0.7, end: 1.0).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));

    Future.delayed(const Duration(milliseconds: 3000), () {
      if (mounted) Navigator.pushReplacement(context, PageRouteBuilder(
        pageBuilder: (_, a, __) => const MainShell(),
        transitionsBuilder: (_, anim, __, child) => FadeTransition(opacity: anim, child: child),
        transitionDuration: const Duration(milliseconds: 800),
      ));
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgDark,
      body: ScanlinesOverlay(
        child: Stack(
          children: [
            // Background glow
            Positioned.fill(
              child: AnimatedBuilder(
                animation: _pulse,
                builder: (_, __) => Container(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      center: Alignment.center,
                      radius: 1.5,
                      colors: [
                        AppColors.primary.withOpacity(_pulse.value * 0.12),
                        AppColors.bgDark,
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // Neon border
            Positioned.fill(
              child: IgnorePointer(
                child: AnimatedBuilder(
                  animation: _pulse,
                  builder: (_, __) => Container(
                    margin: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.primary.withOpacity(_pulse.value * 0.5), width: 1.5),
                      boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(_pulse.value * 0.1), blurRadius: 30, spreadRadius: 5)],
                    ),
                  ),
                ),
              ),
            ),

            // Content
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // GX Logo
                  Container(
                    width: 100, height: 100,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      gradient: const LinearGradient(colors: [AppColors.primary, AppColors.purple], begin: Alignment.topLeft, end: Alignment.bottomRight),
                      boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.4), blurRadius: 30, spreadRadius: 5)],
                    ),
                    child: Center(
                      child: Text('GX', style: GoogleFonts.outfit(fontSize: 44, fontWeight: FontWeight.w900, color: AppColors.bgDark)),
                    ),
                  )
                      .animate()
                      .scale(duration: 700.ms, curve: Curves.elasticOut)
                      .fade(duration: 400.ms),

                  const SizedBox(height: 24),

                  GlitchText('GX ARENA',
                    style: GoogleFonts.outfit(fontSize: 42, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: -1),
                  )
                      .animate(delay: 400.ms)
                      .fade(duration: 600.ms)
                      .slideY(begin: 0.3),

                  const SizedBox(height: 8),

                  GradientText('GAMING CENTRE',
                    colors: [AppColors.primary, AppColors.purple],
                    style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w700, letterSpacing: 4),
                  )
                      .animate(delay: 600.ms)
                      .fade(duration: 600.ms),

                  const SizedBox(height: 60),

                  // Loading dots
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: List.generate(3, (i) => Container(
                      width: 8, height: 8,
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.primary),
                    )
                        .animate(onPlay: (c) => c.repeat(reverse: true))
                        .fade(delay: (i * 150).ms, duration: 400.ms)
                        .scale(begin: const Offset(0.5, 0.5), delay: (i * 150).ms, duration: 400.ms)),
                  ).animate(delay: 1000.ms).fade(duration: 400.ms),

                  const SizedBox(height: 20),
                  Text('Loading the arena...',
                    style: GoogleFonts.outfit(color: AppColors.textMuted, fontSize: 12, letterSpacing: 2),
                  ).animate(delay: 1200.ms).fade(duration: 400.ms),
                ],
              ),
            ),

            // Version
            Positioned(
              bottom: 30, left: 0, right: 0,
              child: Text('v1.0.0 • Ahmedabad & Gandhinagar',
                textAlign: TextAlign.center,
                style: GoogleFonts.outfit(color: AppColors.textMuted, fontSize: 11),
              ).animate(delay: 1500.ms).fade(duration: 400.ms),
            ),
          ],
        ),
      ),
    );
  }
}
