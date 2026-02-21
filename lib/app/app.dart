import 'package:flutter/material.dart';
import '../core/colors.dart';
import '../features/splash/splash_screen.dart';

/// Widget racine de l'application B-percent.
/// Configure le thème global et démarre sur le SplashScreen.
class BPercentApp extends StatelessWidget {
  const BPercentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'B-percent',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'sans-serif',
        scaffoldBackgroundColor: BColors.black,
        colorScheme: ColorScheme.dark(
          primary: BColors.yellow,
          surface: BColors.darkCard,
        ),
      ),
      home: const SplashScreen(),
    );
  }
}
