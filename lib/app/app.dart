import 'package:flutter/material.dart';

class TripMateApp extends StatelessWidget {
  const TripMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Inter' , 
        useMaterial3: true ,
      ),
      home:  const Scaffold(),
    );
  }
}
