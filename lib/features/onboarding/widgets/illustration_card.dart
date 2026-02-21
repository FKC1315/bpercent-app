import 'package:flutter/material.dart';
import '../../../core/colors.dart';
import '../onboarding_data.dart';

/// Carte d'illustration affichée en haut de chaque slide d'onboarding.
/// Contient : motif de fond, numéro de step, icône avec halo, et mini-stats.
class IllustrationCard extends StatelessWidget {
  final OnboardingData data;

  const IllustrationCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: BColors.darkCard,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
        boxShadow: [
          BoxShadow(
            color: BColors.yellow.withOpacity(0.06),
            blurRadius: 40,
            spreadRadius: 0,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Motif de points en fond
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: CustomPaint(painter: _DotPatternPainter()),
            ),
          ),

          // Numéro de step en filigrane
          Positioned(
            right: 20,
            top: 16,
            child: Text(
              data.step,
              style: TextStyle(
                color: BColors.white.withOpacity(0.04),
                fontSize: 100,
                fontWeight: FontWeight.w900,
                letterSpacing: -4,
              ),
            ),
          ),

          // Icône centrale + stats
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Cercle icône avec halo jaune
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: BColors.yellow.withOpacity(0.1),
                    border: Border.all(
                      color: BColors.yellow.withOpacity(0.3),
                      width: 1.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: BColors.yellow.withOpacity(0.15),
                        blurRadius: 30,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: Icon(data.icon, color: BColors.yellow, size: 48),
                ),

                const SizedBox(height: 20),

                // Mini-stats contextuels selon la slide
                _IllustrationStats(step: data.step),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Mini-stats : contenu différent par slide ─────────────────────────────────

class _IllustrationStats extends StatelessWidget {
  final String step;

  const _IllustrationStats({required this.step});

  @override
  Widget build(BuildContext context) {
    return switch (step) {
      '01' => Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _StatChip(label: 'WhatsApp', icon: Icons.chat_bubble_outline_rounded),
            const SizedBox(width: 8),
            _StatChip(label: 'Instagram', icon: Icons.link_rounded),
            const SizedBox(width: 8),
            _StatChip(label: 'Partage',   icon: Icons.ios_share_rounded),
          ],
        ),
      '02' => Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            _StatBadge(value: '+3 000', label: 'FCFA / vente'),
            SizedBox(width: 20),
            _StatBadge(value: '10%',    label: 'de la marge'),
          ],
        ),
      _ => Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            _StatBadge(value: 'Live', label: 'Temps réel', isLive: true),
            SizedBox(width: 20),
            _StatBadge(value: '24/7', label: 'Accessible'),
          ],
        ),
    };
  }
}

// ── Chip (slide 01) ──────────────────────────────────────────────────────────

class _StatChip extends StatelessWidget {
  final String label;
  final IconData icon;

  const _StatChip({required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.06),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: BColors.greyLight, size: 12),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(
              color: BColors.greyLight,
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Badge valeur/label (slides 02 & 03) ─────────────────────────────────────

class _StatBadge extends StatelessWidget {
  final String value;
  final String label;
  final bool isLive;

  const _StatBadge({
    required this.value,
    required this.label,
    this.isLive = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isLive)
              Container(
                width: 7,
                height: 7,
                margin: const EdgeInsets.only(right: 5),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFF4CAF50),
                ),
              ),
            Text(
              value,
              style: const TextStyle(
                color: BColors.yellow,
                fontSize: 22,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.5,
              ),
            ),
          ],
        ),
        Text(
          label,
          style: const TextStyle(
            color: BColors.grey,
            fontSize: 11,
            fontWeight: FontWeight.w400,
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }
}

// ── Painter : motif de points ────────────────────────────────────────────────

class _DotPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.025)
      ..style = PaintingStyle.fill;

    const spacing = 18.0;
    for (double x = spacing; x < size.width; x += spacing) {
      for (double y = spacing; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), 1, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
