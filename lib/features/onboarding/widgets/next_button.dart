import 'package:flutter/material.dart';
import 'package:trip_mate/app/theme/app_colors.dart';

class NextButton extends StatelessWidget {
  const NextButton({super.key, required this.onPressed});
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: 
        onPressed
      ,
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.accent,
        foregroundColor: AppColors.surface,
        fixedSize: const Size(76, 76),

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(64)),
      ),

      child: const Icon(Icons.arrow_forward_ios, size: 32),
    );
  }
}
