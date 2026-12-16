import 'package:flutter/material.dart';
import 'package:trip_mate/app/theme/app_borders.dart';
import 'package:trip_mate/app/theme/app_colors.dart';
import 'package:trip_mate/app/theme/app_text_styles.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.hint,
    required this.prefixIcon,
    this.textInputType,
    this.obscureText = false,
    this.validator,
    this.controller,
    this.textInputAction,
    this.textCapitalization =TextCapitalization.none,
  });
  final String hint;
  final IconData prefixIcon;
  final TextInputType? textInputType;
  final bool obscureText;
  final String? Function(String?)? validator;
  final TextEditingController? controller;
  final TextInputAction? textInputAction;
  final TextCapitalization textCapitalization;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: textInputType,
      validator: validator,
      textInputAction: textInputAction,
      textCapitalization: textCapitalization,
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColors.surface,
        prefixIcon: Icon(prefixIcon),
        prefixIconColor: AppColors.secondary,
        hintText: hint,
        hintStyle: AppTextStyles.body.copyWith(color: AppColors.textSecondary),

        border: AppBorders.input(AppColors.disabled),

        enabledBorder: AppBorders.input(AppColors.disabled),

        focusedBorder: AppBorders.input(AppColors.primary),
        errorBorder: AppBorders.input(Colors.red),
        focusedErrorBorder: AppBorders.input(Colors.red, width: 1.5),
      ),
    );
  }
}
