import 'package:flutter/material.dart';
import 'package:trip_mate/app/routes/app_routes.dart';
import 'package:trip_mate/features/onboarding/widgets/onboarding_widget.dart';

class Onboarding3View extends StatelessWidget {
  const Onboarding3View({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingWidget(
      image: 'assets/images/onboarding/onboarding3.png',
      text: 'High-end leisure projects to choose from',
      caption:
          'The world\'s first-class modern leisure and entertainment method',
      onNext: () => Navigator.pushNamedAndRemoveUntil(
        context,
        AppRoutes.login,
        (route) => false,
      ),
    );
  }
}
