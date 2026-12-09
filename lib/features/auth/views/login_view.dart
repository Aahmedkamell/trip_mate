import 'package:flutter/material.dart';
import 'package:trip_mate/app/helper/validators.dart';
import 'package:trip_mate/app/theme/app_colors.dart';
import 'package:trip_mate/app/theme/app_spacing.dart';
import 'package:trip_mate/app/theme/app_text_styles.dart';
import 'package:trip_mate/features/auth/widgets/custom_text_field.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(26.0),
          child: Center(
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                
                  children: [
                    Text(
                      'Sign in',
                      style: AppTextStyles.display.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                
                    CustomTextField(
                      hint: 'Enter e-mail address',
                      prefixIcon: Icons.mail_sharp,
                      textInputType: TextInputType.emailAddress,
                      validator : Validators.email,
                    ),
                
                    const SizedBox(height: AppSpacing.lg),
                    CustomTextField(
                      hint: 'Enter Password',
                      prefixIcon: Icons.key,
                      obscureText: true,
                      validator: Validators.password,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
