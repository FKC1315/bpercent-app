import 'package:flutter/material.dart';
import '../../../core/colors.dart';
import '../onboarding_data.dart';
import 'illustration_card.dart';

/// Affiche le contenu d'une slide d'onboarding :
/// illustration en haut, badge + titre + sous-titre en bas.
///
/// Les animations [contentFade] et [contentSlide] sont pilotées
/// par le parent [OnboardingScreen] pour rester synchronisées
/// avec le changement de page.
class OnboardingPage extends StatelessWidget {
  final OnboardingData data;
  final Animation<double> contentFade;
  final Animation<Offset> contentSlide;

  const OnboardingPage({
    super.key,
    required this.data,
    required this.contentFade,
    required this.contentSlide,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 80,
        bottom: 160,
        left: 28,
        right: 28,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Illustration animée ────────────────────────────────────────
          Expanded(
            flex: 5,
            child: FadeTransition(
              opacity: contentFade,
              child: SlideTransition(
                position: contentSlide,
                child: IllustrationCard(data: data),
              ),
            ),
          ),

          const SizedBox(height: 40),

          // ── Texte animé ────────────────────────────────────────────────
          Expanded(
            flex: 3,
            child: FadeTransition(
              opacity: contentFade,
              child: SlideTransition(
                position: contentSlide,
                child: _PageText(data: data),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Texte de la slide (badge + titre + sous-titre) ───────────────────────────

class _PageText extends StatelessWidget {
  final OnboardingData data;

  const _PageText({required this.data});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Badge accent jaune
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: BColors.yellowGlow,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: BColors.yellow.withOpacity(0.3)),
          ),
          child: Text(
            data.accentText,
            style: const TextStyle(
              color: BColors.yellow,
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 2,
            ),
          ),
        ),

        const SizedBox(height: 16),

        // Titre principal
        Text(
          data.title,
          style: const TextStyle(
            color: BColors.white,
            fontSize: 38,
            fontWeight: FontWeight.w800,
            letterSpacing: -1.2,
            height: 1.1,
          ),
        ),

        const SizedBox(height: 14),

        // Sous-titre descriptif
        Text(
          data.subtitle,
          style: const TextStyle(
            color: BColors.greyLight,
            fontSize: 15,
            fontWeight: FontWeight.w400,
            height: 1.6,
          ),
        ),
      ],
    );
  }
}
