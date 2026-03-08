import 'dart:async';
import 'package:flutter/material.dart';
import 'package:musium/presentation/splash/viewmodel/splash_viewmodel.dart';
import '../../onboarding/view/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    SplashViewmodel.moveToOnboarding();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Image.asset(
          "assets/icons/musium.png",
          width: 1600,
          height: 1600,
        ),
      ),
    );
  }
}