// lib/screens/loading/loading_screen.dart
import 'package:flutter/material.dart';
import 'dart:async';
import '../../core/routes.dart'; // ✅ استدعاء المسارات

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen>
    with TickerProviderStateMixin {
  late AnimationController _rotationController;
  late AnimationController _logoController;
  int dotCount = 0;

  @override
  void initState() {
    super.initState();

    // 🔹 أنيميشن دوران للـ Loader
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();

    // 🔹 أنيميشن Zoom In/Out للـ Logo
    _logoController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
      lowerBound: 0.9,
      upperBound: 1.1,
    )..repeat(reverse: true);

    // 🔹 نقاط تتحرك كل نصف ثانية
    Timer.periodic(const Duration(milliseconds: 500), (timer) {
      if (!mounted) return;
      setState(() {
        dotCount = (dotCount + 1) % 4; // 0 → 3 نقاط
      });
    });

    // 🔹 بعد 3 ثواني يقرر يروح فين
    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        final args = ModalRoute.of(context)?.settings.arguments;

        if (args == "logout") {
          Navigator.pushReplacementNamed(context, Routes.login);
        } else {
          Navigator.pushReplacementNamed(context, Routes.second);
        }
      }
    });
  }

  @override
  void dispose() {
    _rotationController.dispose();
    _logoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // 🔥 خلفية متدرجة عصرية
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 🌟 اللوجو مع أنيميشن Zoom In/Out
              ScaleTransition(
                scale: _logoController,
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        // ignore: deprecated_member_use
                        color: Colors.white.withOpacity(0.6),
                        blurRadius: 30,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: Image.asset(
                    "assets/images/logo.png", // ✅ ضع اللوجو هنا
                    width: 140,
                    height: 140,
                  ),
                ),
              ),

              const SizedBox(height: 50),

              // 🔄 Loader بدوران دائري أنيق
              RotationTransition(
                turns: _rotationController,
                child: Container(
                  width: 90,
                  height: 90,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 4),
                  ),
                  child: const CircularProgressIndicator(
                    strokeWidth: 5,
                    color: Colors.white,
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // ⏳ نص مع نقاط متحركة
              Text(
                "جاري التحميل${"." * dotCount}",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
