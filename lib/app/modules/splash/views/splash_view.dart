import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import '../controllers/splash_controller.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    // Just to initialize the controller
    controller;

    return Scaffold(
      // backgroundColor: const Color(0xFF0F2027), // Matching the dark gradient theme
      body: Center(
        child: Lottie.asset(
          'assets/lotti/QR Scan Successful.json',
          width: 250,
          height: 250,
          fit: BoxFit.contain,
          repeat: false,
        ),
      ),
    );
  }
}
