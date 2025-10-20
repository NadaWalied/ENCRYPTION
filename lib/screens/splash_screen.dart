import 'package:flutter/material.dart';
import 'dart:async';

import 'gradient_background.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  String _displayedText = "";
  final String _fullText = "Encrypt it before they see it 👀";
  bool _showAppName = false;
  int _index = 0;

  @override
  void initState() {
    super.initState();

    _startTypingAnimation();

    // بعد 10 ثواني ينتقل للهوم
    Timer(const Duration(seconds: 10), () {
      Navigator.pushReplacementNamed(context, '/HomeScreen');
    });
  }

  void _startTypingAnimation() {
    // بعد ثانية يظهر اسم التطبيق
    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        _showAppName = true;
      });
    });

    // بعد ثانيتين تبدأ الجملة تكتب نفسها
    Future.delayed(const Duration(seconds: 2), () {
      Timer.periodic(const Duration(milliseconds: 120), (timer) {
        if (_index < _fullText.length) {
          setState(() {
            _displayedText += _fullText[_index];
            _index++;
          });
        } else {
          timer.cancel();
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedGradientBackground(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 200),

              Center(
                child: const Center(
                  child: Icon(
                    Icons.lock_open,
                    size: 150,
                    color: Color(0xFF7177F3),
                  ),
                ),
              ),

              const SizedBox(height: 50),

              // 🔹 اسم التطبيق
              AnimatedOpacity(
                opacity: _showAppName ? 1 : 0,
                duration: const Duration(seconds: 1),
                child: const Text(
                  "Welcome\nto ENCRYP7",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 35,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF7177F3),
                    fontFamily: 'Times New Roman',
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // 🔹 الجملة اللي بتتكتب تدريجيًا
              Text(
                _displayedText,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 25,
                  color: Color(0xFF7177F3),
                  fontWeight: FontWeight.w300,
                  fontStyle: FontStyle.italic,
                  fontFamily: 'Times New Roman',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
