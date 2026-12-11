import 'package:flutter/material.dart';
import 'package:trip_mate/app/theme/app_colors.dart';
import 'package:trip_mate/app/theme/app_text_styles.dart';

class CustomAppButton extends StatelessWidget {
  const CustomAppButton({
    super.key,
    this.backgroundColor = AppColors.accent,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
  });
  final Color backgroundColor;
  final String text;
  final VoidCallback onPressed;
  final bool isLoading;
  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: isLoading ? null : onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: backgroundColor,
        maximumSize: const Size.fromHeight(52),
        fixedSize: const Size(356, 54),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(36)),
      ),

      child: isLoading
          ? const SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : (Text(text, style: AppTextStyles.heading2)),
    );
  }
}
