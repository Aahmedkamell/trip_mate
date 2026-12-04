import 'package:flutter/material.dart';
import 'package:trip_mate/app/routes/app_routes.dart';
import 'package:trip_mate/app/theme/app_colors.dart';
import 'package:trip_mate/app/theme/app_spacing.dart';
import 'package:trip_mate/features/onboarding/views/onboarding1_view.dart';
import 'package:trip_mate/features/onboarding/views/onboarding2_view.dart';
import 'package:trip_mate/features/onboarding/views/onboarding3_view.dart';
import 'package:trip_mate/features/onboarding/widgets/next_button.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  final PageController pageController = PageController();
  int currentIndex = 0;

  void nextPage() {
    if (currentIndex < 2) {
      pageController.nextPage(
       duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushReplacementNamed(context, AppRoutes.home);
    }
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          Expanded(
            child: PageView(
              controller: pageController,
              onPageChanged: (index) {
                setState(() {
                  currentIndex = index;
                });
              },
              children: const [
                Onboarding1View(),
                Onboarding2View(),
                Onboarding3View(),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: List.generate(
                    3,
                    (index) => Container(
                      margin: const EdgeInsets.only(right: 6),
                      width: currentIndex == index ? 24 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: currentIndex == index
                            ? AppColors.primary
                            : AppColors.textSecondary,
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
                NextButton(onPressed: nextPage),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
