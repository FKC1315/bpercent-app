import 'package:flutter/material.dart';
import '../../core/colors.dart';
import 'onboarding_data.dart';
import 'widgets/bottom_controls.dart';
import 'widgets/onboarding_page.dart';

/// Écran d'onboarding principal.
/// Gère la pagination, les animations de transition entre slides,
/// et la navigation vers l'écran d'authentification.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with SingleTickerProviderStateMixin {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  late AnimationController _pageAnimController;
  late Animation<double> _contentFade;
  late Animation<Offset> _contentSlide;

  @override
  void initState() {
    super.initState();

    _pageAnimController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _contentFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _pageAnimController, curve: Curves.easeOut),
    );

    _contentSlide = Tween<Offset>(
      begin: const Offset(0.06, 0),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _pageAnimController, curve: Curves.easeOut),
    );

    _pageAnimController.forward();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _pageAnimController.dispose();
    super.dispose();
  }

  // ── Navigation ─────────────────────────────────────────────────────────────

  void _onPageChanged(int index) {
    setState(() => _currentPage = index);
  }

  void _nextPage() {
    if (_currentPage < kOnboardingPages.length - 1) {
      _pageAnimController.reset();
      _pageController.nextPage(
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeInOut,
      );
      _pageAnimController.forward();
    } else {
      _navigateToAuth();
    }
  }

  void _navigateToAuth() {
    // TODO: remplacer par Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const AuthScreen()))
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('→ Navigation vers Inscription / Connexion'),
        backgroundColor: BColors.darkCard,
      ),
    );
  }

  // ── Build ───────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: BColors.black,
      body: Stack(
        children: [
          // Grille de fond
          const _GridBackground(),

          // Slides
          PageView.builder(
            controller: _pageController,
            onPageChanged: _onPageChanged,
            itemCount: kOnboardingPages.length,
            itemBuilder: (context, index) {
              return OnboardingPage(
                data: kOnboardingPages[index],
                contentFade: _contentFade,
                contentSlide: _contentSlide,
              );
            },
          ),

          // Contrôles bas de page
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: BottomControls(
              currentPage: _currentPage,
              totalPages: kOnboardingPages.length,
              onNext: _nextPage,
              onSkip: _navigateToAuth,
            ),
          ),

          // Logo en haut à gauche
          Positioned(
            top: MediaQuery.of(context).padding.top + 16,
            left: 24,
            child: const _TopLogo(),
          ),

          // Bouton "Passer" en haut à droite (masqué sur la dernière slide)
          if (_currentPage < kOnboardingPages.length - 1)
            Positioned(
              top: MediaQuery.of(context).padding.top + 16,
              right: 24,
              child: GestureDetector(
                onTap: _navigateToAuth,
                child: const Text(
                  'Passer',
                  style: TextStyle(
                    color: BColors.grey,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ── Logo top-left ─────────────────────────────────────────────────────────────

class _TopLogo extends StatelessWidget {
  const _TopLogo();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Pastille B%
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: BColors.yellow,
            boxShadow: [
              BoxShadow(
                color: BColors.yellow.withOpacity(0.3),
                blurRadius: 16,
                spreadRadius: 1.6,
              ),
            ],
          ),
          child: const Center(
            child: Text(
              'B%',
              style: TextStyle(
                color: BColors.black,
                fontSize: 11.5,
                fontWeight: FontWeight.w900,
                letterSpacing: -0.5,
              ),
            ),
          ),
        ),

        const SizedBox(width: 10),

        // Texte B-percent
        RichText(
          text: const TextSpan(
            children: [
              TextSpan(
                text: 'B',
                style: TextStyle(
                  color: BColors.yellow,
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.5,
                ),
              ),
              TextSpan(
                text: '-percent',
                style: TextStyle(
                  color: BColors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w300,
                  letterSpacing: -0.5,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ── Grille de fond ────────────────────────────────────────────────────────────

class _GridBackground extends StatelessWidget {
  const _GridBackground();

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: CustomPaint(painter: _GridPainter()),
    );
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
