import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_student_data/onboarding_screen/on_boarding_screen.dart';
import 'package:flutter_student_data/screens/bottom_nav_bar_screen.dart';
import 'package:flutter_student_data/screens/login_screen.dart';
import 'package:flutter_student_data/services/shared_pref_services.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Future<void> checkLogin() async {
    bool isFirstTime = await SharedPrefService().getFirstTime();

    bool isLogin = await SharedPrefService().getLoginStatus();

    if (isFirstTime) {
      Timer(const Duration(seconds: 2), () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const OnBoardingScreen()),
        );
      });
    } else if (isLogin) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const BottomNavBarScreen()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    checkLogin();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF0B1026), Color(0xFF3126B8)],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                "assests/images/splash_img.png",
                width: 140,
                height: 140,
              ),

              const SizedBox(height: 30),

              const Text(
                "Smart Student",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                "Study • Organize • Succeed",
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),

              const SizedBox(height: 90),

              const CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 3,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
