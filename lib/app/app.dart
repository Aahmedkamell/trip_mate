import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:trip_mate/app/routes/app_routes.dart';
import 'package:trip_mate/features/auth/cubit/auth_cubit.dart';
import 'package:trip_mate/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:trip_mate/features/auth/data/repositories/auth_repository.dart';
import 'package:trip_mate/features/auth/views/login_view.dart';
import 'package:trip_mate/features/auth/views/sign_up_view.dart';
import 'package:trip_mate/features/home/views/home_view.dart';
import 'package:trip_mate/features/onboarding/views/onboarding1_view.dart';
import 'package:trip_mate/features/onboarding/views/onboarding2_view.dart';
import 'package:trip_mate/features/onboarding/views/onboarding3_view.dart';
import 'package:trip_mate/features/splash/views/splash_view.dart';

import 'theme/app_theme.dart';

class TripMateApp extends StatelessWidget {
  const TripMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit(AuthRepository(AuthRemoteDataSource())),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,

        initialRoute: AppRoutes.splash,
        routes: {
          AppRoutes.splash: (context) => SplashView(),
          AppRoutes.onboarding1: (context) => Onboarding1View(),
          AppRoutes.onboarding2: (context) => Onboarding2View(),
          AppRoutes.onboarding3: (context) => Onboarding3View(),
          AppRoutes.home: (context) => HomeView(),
          AppRoutes.login: (context) => LoginView(),
          AppRoutes.signup: (context) => SignUpView(),
          AppRoutes.forgetPassword: (context) => Placeholder(),
        },
      ),
    );
  }
}
