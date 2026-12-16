import 'package:flutter/material.dart';
import 'package:trip_mate/app/helper/validators.dart';
import 'package:trip_mate/app/routes/app_routes.dart';
import 'package:trip_mate/app/theme/app_colors.dart';
import 'package:trip_mate/app/theme/app_spacing.dart';
import 'package:trip_mate/app/theme/app_text_styles.dart';
import 'package:trip_mate/core/widgets/custom_app_button.dart';
import 'package:trip_mate/features/auth/widgets/auth_footer.dart';
import 'package:trip_mate/features/auth/widgets/custom_text_field.dart';
import 'package:trip_mate/features/auth/widgets/google_sign_in_buttton.dart';
import 'package:trip_mate/features/auth/widgets/or_divider.dart';

class SignUpView extends StatefulWidget {
  const SignUpView({super.key});

  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  void _onSignupPressed() {
    if (_formKey.currentState!.validate()) {
      Navigator.pushReplacementNamed(context, AppRoutes.home);
    }
  }

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  void _onGoogleSignup() {
    // الـ logic هيتضاف بعدين
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(26.0),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    'Create account',
                    style: AppTextStyles.display.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),

                  Text(
                    'Plan your next trip with Trip Mate',
                    style: AppTextStyles.body.copyWith(
                      color: AppColors.secondary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),

                  CustomTextField(
                    hint: 'Full Name',
                    prefixIcon: Icons.person_2_outlined,
                    textInputType: TextInputType.name,
                    validator: Validators.name,
                    textInputAction: TextInputAction.next,
                    textCapitalization: TextCapitalization.words,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  CustomTextField(
                    hint: 'Email',
                    prefixIcon: Icons.mail_outlined,
                    textInputType: TextInputType.emailAddress,
                    validator: Validators.email,
                    textInputAction: TextInputAction.next,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  CustomTextField(
                    hint: 'Password',
                    prefixIcon: Icons.lock_outlined,
                    textInputType: TextInputType.visiblePassword,
                    validator: Validators.password,
                    obscureText: true,
                    controller: _passwordController,
                    textInputAction: TextInputAction.next,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  CustomTextField(
                    hint: 'Confirm Password',
                    prefixIcon: Icons.verified_user_outlined,
                    textInputType: TextInputType.visiblePassword,
                    obscureText: true,
                    textInputAction: TextInputAction.done,
                    validator: (value) => Validators.confirmPassword(
                      value,
                      _passwordController.text,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  CustomAppButton(text: 'Sign up', onPressed: _onSignupPressed),
                  const SizedBox(height: AppSpacing.xl),
                  const OrDivider(),
                  const SizedBox(height: AppSpacing.lg),
                  GoogleSignInButtton(
                    text: 'Sign up with Google',
                    onPressed: _onGoogleSignup,
                  ),
                  SizedBox(height: AppSpacing.lg),
                  AuthFooter(
                    text: 'Already have an account?',
                    actionText: 'Log in',
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
