import 'package:flutter/material.dart';
import 'package:trip_mate/app/routes/app_routes.dart';
import 'package:trip_mate/features/onboarding/widgets/onboarding_widget.dart';

class Onboarding1View extends StatelessWidget {
  const Onboarding1View({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingWidget(
      image: 'assets/images/onboarding/onboarding1.png',
      text: 'Make your own private travel plan',
      caption: 'Formulate your strategy to receive wonderful gift packs',
      onNext: () => Navigator.pushNamed(context, AppRoutes.onboarding2),
    );
  }
}
