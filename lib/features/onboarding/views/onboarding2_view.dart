import 'package:flutter/material.dart';
import 'package:trip_mate/app/routes/app_routes.dart';
import 'package:trip_mate/features/onboarding/widgets/onboarding_widget.dart';

class Onboarding2View extends StatelessWidget {
  const Onboarding2View({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingWidget(
      image: 'assets/images/onboarding/onboarding2.png',
      text: 'Customize your High-end travel',
      caption: 'Countless high-end entertainment facilities',
      onNext: () => Navigator.pushNamed(context, AppRoutes.onboarding3),
    );
  }
}
