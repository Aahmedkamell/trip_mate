import 'package:flutter/material.dart';
import 'package:trip_mate/app/theme/app_colors.dart';
import 'package:trip_mate/app/theme/app_spacing.dart';
import 'package:trip_mate/app/theme/app_text_styles.dart';
import 'package:trip_mate/features/onboarding/widgets/next_button.dart';

class OnboardingWidget extends StatelessWidget {
  const OnboardingWidget({
    super.key,
    required this.image,
    required this.text,
    required this.caption,
    required this.onNext,
  });
  final String image;
  final String text;
  final String caption;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(
                image,
                width: MediaQuery.sizeOf(context).width * 0.9,
                fit: BoxFit.contain,
              ),
              Text(
                text,
                textAlign: TextAlign.center,
                style: AppTextStyles.display.copyWith(
                  color: AppColors.primary,
                  fontSize: 28,
                ),
              ),
              SizedBox(height: AppSpacing.lg),

              Text(
                caption,
                textAlign: TextAlign.center,

                style: AppTextStyles.heading3.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              SizedBox(height: AppSpacing.lg),
              NextButton(onPressed: onNext),
            ],
          ),
        ),
      ),
    );
  }
}
