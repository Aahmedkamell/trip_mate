import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:trip_mate/app/theme/app_colors.dart';
import 'package:trip_mate/features/home/views/home_view.dart';
import 'package:lottie/lottie.dart';
import 'package:trip_mate/features/onboarding/views/onboarding1_view.dart';
import 'package:trip_mate/features/onboarding/views/onboarding2_view.dart';

class SplashView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedSplashScreen(
      splash: Column(
        children: [
          Center(
            child: Lottie.asset(
              'assets/lottie/Travel icons - Airplane.json',
              repeat: false,
              width: 200,
            ),
          ),
        ],
      ),
      nextScreen: const Onboarding2View(),
      splashIconSize: 300,
      backgroundColor: AppColors.primary,
    );
  }
}
