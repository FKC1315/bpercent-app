import 'package:flutter/material.dart';
import '../../../core/colors.dart';

/// Barre de navigation en bas de l'onboarding.
/// Contient les indicateurs de progression (dots) et le bouton Suivant/Commencer.
class BottomControls extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final VoidCallback onNext;
  final VoidCallback onSkip;

  const BottomControls({
    super.key,
    required this.currentPage,
    required this.totalPages,
    required this.onNext,
    required this.onSkip,
  });

  @override
  Widget build(BuildContext context) {
    final isLast = currentPage == totalPages - 1;

    return Container(
      padding: EdgeInsets.only(
        left: 28,
        right: 28,
        top: 20,
        bottom: MediaQuery.of(context).padding.bottom + 24,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            BColors.black.withOpacity(0),
            BColors.black.withOpacity(0.95),
            BColors.black,
          ],
        ),
      ),
      child: Row(
        children: [
          // ── Indicateurs de progression ───────────────────────────────
          _PageDots(currentPage: currentPage, totalPages: totalPages),

          const Spacer(),

          // ── Bouton Suivant / Commencer ───────────────────────────────
          _NextButton(isLast: isLast, onTap: onNext),
        ],
      ),
    );
  }
}

// ── Dots de progression ──────────────────────────────────────────────────────

class _PageDots extends StatelessWidget {
  final int currentPage;
  final int totalPages;

  const _PageDots({required this.currentPage, required this.totalPages});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(totalPages, (index) {
        final isActive = index == currentPage;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
          width: isActive ? 28 : 8,
          height: 8,
          margin: const EdgeInsets.only(right: 6),
          decoration: BoxDecoration(
            color: isActive ? BColors.yellow : BColors.grey.withOpacity(0.4),
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }
}

// ── Bouton principal ─────────────────────────────────────────────────────────

class _NextButton extends StatelessWidget {
  final bool isLast;
  final VoidCallback onTap;

  const _NextButton({required this.isLast, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
        height: 54,
        padding: const EdgeInsets.symmetric(horizontal: 28),
        decoration: BoxDecoration(
          color: BColors.yellow,
          borderRadius: BorderRadius.circular(27),
          boxShadow: [
            BoxShadow(
              color: BColors.yellow.withOpacity(0.3),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: Text(
                isLast ? 'Commencer' : 'Suivant',
                key: ValueKey(isLast),
                style: const TextStyle(
                  color: BColors.black,
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.2,
                ),
              ),
            ),
            const SizedBox(width: 8),
            const Icon(
              Icons.arrow_forward_rounded,
              color: BColors.black,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }
}
