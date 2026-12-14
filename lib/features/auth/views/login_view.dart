import 'package:flutter/material.dart';
import 'package:trip_mate/app/helper/validators.dart';
import 'package:trip_mate/app/routes/app_routes.dart';
import 'package:trip_mate/app/theme/app_colors.dart';
import 'package:trip_mate/app/theme/app_spacing.dart';
import 'package:trip_mate/app/theme/app_text_styles.dart';
import 'package:trip_mate/core/widgets/custom_app_button.dart';
import 'package:trip_mate/features/auth/widgets/custom_text_field.dart';
import 'package:trip_mate/features/auth/widgets/google_sign_in_buttton.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _formKey = GlobalKey<FormState>();
  void _onLoginPressed() {
    if (_formKey.currentState!.validate()) {
      Navigator.pushReplacementNamed(context, AppRoutes.home);
    }
  }

  void _onGoogleSignIn() {
    // الـ logic هيتضاف بعدين
  }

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
                      validator: Validators.email,
                    ),

                    const SizedBox(height: AppSpacing.lg),
                    CustomTextField(
                      hint: 'Enter Password',
                      prefixIcon: Icons.key,
                      obscureText: true,
                      validator: Validators.password,
                    ),
                   /// const SizedBox(height: AppSpacing.sm),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () => Navigator.pushNamed(
                          context,
                          AppRoutes.forgetPassword,
                        ),
                        child: Text('Forgot Password?'),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),

                    CustomAppButton(
                      text: 'Continue',
                      onPressed: _onLoginPressed,
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          Expanded(child: Divider(color: Colors.grey.shade300)),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: Text(
                              ' OR ',
                              style: TextStyle(color: AppColors.textPrimary),
                            ),
                          ),
                          Expanded(child: Divider(color: Colors.grey.shade300)),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),

                    GoogleSignInButtton(
                      text: 'Sign in with Google',
                      onPressed: _onGoogleSignIn,
                    ),
                    SizedBox(height: AppSpacing.lg),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Don\'t have an account?',
                          style: TextStyle(color: AppColors.primary),
                        ),
                        TextButton(
                          onPressed: () =>
                              Navigator.pushNamed(context, AppRoutes.signup),
                          child: const Text('Sign up'),
                        ),
                      ],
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
