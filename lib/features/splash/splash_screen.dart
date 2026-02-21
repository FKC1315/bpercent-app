import 'package:flutter/material.dart';
import '../../core/colors.dart';
import '../onboarding/onboarding_screen.dart';

/// Écran de démarrage animé de B-percent.
/// Séquence : logo élastique → texte glissant → fade-out → OnboardingScreen.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  // Controllers
  late AnimationController _glowController;
  late AnimationController _logoController;
  late AnimationController _textController;
  late AnimationController _exitController;

  // Animations
  late Animation<double> _glowAnim;
  late Animation<double> _logoScale;
  late Animation<double> _logoOpacity;
  late Animation<double> _textOpacity;
  late Animation<Offset> _textSlide;
  late Animation<double> _exitOpacity;

  @override
  void initState() {
    super.initState();
    _initAnimations();
    _startSequence();
  }

  void _initAnimations() {
    // Halo pulsant en fond
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);

    // Logo : apparition élastique
    _logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    // Texte : glissement vers le haut
    _textController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    // Sortie : fondu vers le noir
    _exitController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _glowAnim = Tween<double>(begin: 0.4, end: 1.0).animate(
      CurvedAnimation(parent: _glowController, curve: Curves.easeInOut),
    );

    _logoScale = Tween<double>(begin: 0.4, end: 1.0).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.elasticOut),
    );

    _logoOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _logoController,
        curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
      ),
    );

    _textOpacity = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _textController, curve: Curves.easeOut));

    _textSlide = Tween<Offset>(
      begin: const Offset(0, 0.4),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _textController, curve: Curves.easeOut));

    _exitOpacity = Tween<double>(
      begin: 1.0,
      end: 0.0,
    ).animate(CurvedAnimation(parent: _exitController, curve: Curves.easeIn));
  }

  Future<void> _startSequence() async {
    await Future.delayed(const Duration(milliseconds: 300));
    await _logoController.forward();
    await Future.delayed(const Duration(milliseconds: 200));
    await _textController.forward();
    await Future.delayed(const Duration(milliseconds: 1200));
    await _exitController.forward();

    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => const OnboardingScreen(),
        transitionDuration: const Duration(milliseconds: 600),
        transitionsBuilder: (_, animation, __, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    );
  }

  @override
  void dispose() {
    _glowController.dispose();
    _logoController.dispose();
    _textController.dispose();
    _exitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: BColors.black,
      body: AnimatedBuilder(
        animation: _exitController,
        builder: (context, child) =>
            Opacity(opacity: _exitOpacity.value, child: child),
        child: Stack(
          children: [
            // Grille de fond
            const _SplashGrid(),

            // Halo jaune animé
            _GlowCircle(animation: _glowAnim),

            // Logo + texte
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _AnimatedLogo(
                    scaleAnim: _logoScale,
                    opacityAnim: _logoOpacity,
                  ),
                  const SizedBox(height: 28),
                  _AnimatedTagline(
                    opacityAnim: _textOpacity,
                    slideAnim: _textSlide,
                  ),
                ],
              ),
            ),

            // Loader bas de page
            _BottomLoader(opacityAnim: _textOpacity),
          ],
        ),
      ),
    );
  }
}

// ── Halo pulsant ──────────────────────────────────────────────────────────────

class _GlowCircle extends StatelessWidget {
  final Animation<double> animation;

  const _GlowCircle({required this.animation});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, _) {
        return Center(
          child: Container(
            width: 280,
            height: 280,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: BColors.yellow.withOpacity(0.12 * animation.value),
                  blurRadius: 120,
                  spreadRadius: 60,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ── Logo animé ────────────────────────────────────────────────────────────────

class _AnimatedLogo extends StatelessWidget {
  final Animation<double> scaleAnim;
  final Animation<double> opacityAnim;

  const _AnimatedLogo({required this.scaleAnim, required this.opacityAnim});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: scaleAnim,
      builder: (context, _) {
        return Opacity(
          opacity: opacityAnim.value,
          child: Transform.scale(
            scale: scaleAnim.value,
            child: _BPercentLogo(size: 100),
          ),
        );
      },
    );
  }
}

// ── Tagline animée ────────────────────────────────────────────────────────────

class _AnimatedTagline extends StatelessWidget {
  final Animation<double> opacityAnim;
  final Animation<Offset> slideAnim;

  const _AnimatedTagline({required this.opacityAnim, required this.slideAnim});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: opacityAnim,
      builder: (context, _) {
        return SlideTransition(
          position: slideAnim,
          child: Opacity(
            opacity: opacityAnim.value,
            child: Column(
              children: [
                RichText(
                  text: const TextSpan(
                    children: [
                      TextSpan(
                        text: 'B',
                        style: TextStyle(
                          color: BColors.yellow,
                          fontSize: 42,
                          fontWeight: FontWeight.w900,
                          letterSpacing: -1,
                          height: 1,
                        ),
                      ),
                      TextSpan(
                        text: '-percent',
                        style: TextStyle(
                          color: BColors.white,
                          fontSize: 42,
                          fontWeight: FontWeight.w300,
                          letterSpacing: -1,
                          height: 1,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Vends. Partage. Gagne.',
                  style: TextStyle(
                    color: BColors.grey,
                    fontSize: 14,
                    letterSpacing: 2.5,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ── Loader bas de page ────────────────────────────────────────────────────────

class _BottomLoader extends StatelessWidget {
  final Animation<double> opacityAnim;

  const _BottomLoader({required this.opacityAnim});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 60,
      left: 0,
      right: 0,
      child: AnimatedBuilder(
        animation: opacityAnim,
        builder: (context, _) => Opacity(
          opacity: opacityAnim.value,
          child: const Center(child: _PulsingDots()),
        ),
      ),
    );
  }
}

// ── Logo pastille B% ──────────────────────────────────────────────────────────

class _BPercentLogo extends StatelessWidget {
  final double size;

  const _BPercentLogo({required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: BColors.yellow,
        boxShadow: [
          BoxShadow(
            color: BColors.yellow.withOpacity(0.3),
            blurRadius: size * 0.5,
            spreadRadius: size * 0.05,
          ),
        ],
      ),
      child: Center(
        child: Text(
          'B%',
          style: TextStyle(
            color: BColors.black,
            fontSize: size * 0.36,
            fontWeight: FontWeight.w900,
            letterSpacing: -1,
          ),
        ),
      ),
    );
  }
}

// ── Grille de fond du splash ──────────────────────────────────────────────────

class _SplashGrid extends StatelessWidget {
  const _SplashGrid();

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(child: CustomPaint(painter: _GridPainter()));
  }
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final linePaint = Paint()
      ..color = Colors.white.withOpacity(0.03)
      ..strokeWidth = 0.8;

    const spacing = 36.0;

    for (double x = 0; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), linePaint);
    }
    for (double y = 0; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), linePaint);
    }

    final dotPaint = Paint()
      ..color = const Color(0xFFF5C518).withOpacity(0.04)
      ..style = PaintingStyle.fill;

    for (double x = 0; x < size.width; x += spacing) {
      for (double y = 0; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), 1.5, dotPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ── Dots pulsants (loader) ────────────────────────────────────────────────────

class _PulsingDots extends StatefulWidget {
  const _PulsingDots();

  @override
  State<_PulsingDots> createState() => _PulsingDotsState();
}

class _PulsingDotsState extends State<_PulsingDots>
    with TickerProviderStateMixin {
  final List<AnimationController> _controllers = [];
  final List<Animation<double>> _animations = [];

  @override
  void initState() {
    super.initState();
    for (int i = 0; i < 3; i++) {
      final controller = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 600),
      );
      _controllers.add(controller);
      _animations.add(
        Tween<double>(
          begin: 0.3,
          end: 1.0,
        ).animate(CurvedAnimation(parent: controller, curve: Curves.easeInOut)),
      );
      Future.delayed(Duration(milliseconds: i * 180), () {
        if (mounted) controller.repeat(reverse: true);
      });
    }
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(3, (i) {
        return AnimatedBuilder(
          animation: _animations[i],
          builder: (context, _) => Container(
            width: 6,
            height: 6,
            margin: const EdgeInsets.symmetric(horizontal: 3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: BColors.yellow.withOpacity(_animations[i].value),
            ),
          ),
        );
      }),
    );
  }
}
