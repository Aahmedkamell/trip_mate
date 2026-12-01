import 'package:flutter/material.dart';
import 'theme/app_theme.dart';

class TripMateApp extends StatelessWidget {
  const TripMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
            home:  const Scaffold(),

    );
    
  }
}
