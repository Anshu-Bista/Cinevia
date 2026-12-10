
import 'package:cinevia/pages/onboarding1_page.dart';
import 'package:cinevia/pages/registration_page.dart';
import 'package:flutter/material.dart';

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Onboarding1Page(),
    );
  }
}

