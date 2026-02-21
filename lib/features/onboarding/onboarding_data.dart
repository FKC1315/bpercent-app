import 'package:flutter/material.dart';

/// Modèle de données pour une slide d'onboarding.
class OnboardingData {
  final String step;
  final String title;
  final String subtitle;
  final IconData icon;
  final String accentText;

  const OnboardingData({
    required this.step,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accentText,
  });
}

/// Liste des 3 slides d'onboarding de B-percent.
const List<OnboardingData> kOnboardingPages = [
  OnboardingData(
    step: '01',
    title: 'Partagez,\ngagnez.',
    subtitle:
        'Obtenez un lien unique pour chaque produit du catalogue et partagez-le à votre réseau.',
    icon: Icons.share_rounded,
    accentText: 'RÉFÉRENT',
  ),
  OnboardingData(
    step: '02',
    title: 'Chaque vente\nvous rapporte.',
    subtitle:
        'Quand un client achète via votre lien — en ligne ou en boutique — vous touchez une part de la marge.',
    icon: Icons.bolt_rounded,
    accentText: 'COMMISSION',
  ),
  OnboardingData(
    step: '03',
    title: 'Transparent.\nEn temps réel.',
    subtitle:
        'Suivez vos gains, vos ventes et votre portefeuille virtuel depuis votre tableau de bord.',
    icon: Icons.bar_chart_rounded,
    accentText: 'TABLEAU DE BORD',
  ),
];
