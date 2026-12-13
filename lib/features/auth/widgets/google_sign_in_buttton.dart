import 'package:flutter/material.dart';
import 'package:trip_mate/app/theme/app_spacing.dart';
import 'package:trip_mate/app/theme/app_text_styles.dart';

class GoogleSignInButtton extends StatelessWidget {
  const GoogleSignInButtton({
    super.key,
    required this.onPressed,
    this.isLoading = false,
    required this.text,
  });
  final VoidCallback onPressed;
  final bool isLoading;
  final String text;
  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: isLoading ? null : onPressed,
      style: OutlinedButton.styleFrom(
        backgroundColor: Colors.white,
        maximumSize: const Size.fromHeight(52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(36)),
      ),

      child: isLoading
          ? SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    "assets/images/logo/google_logo.png",
                    height: 20,
                    width: 20,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Text(text, style: AppTextStyles.heading2),
                ],
              ),
            ),
    );
  }
}
