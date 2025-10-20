import 'package:flutter/material.dart';

class AnimatedGradientBackground extends StatelessWidget {
  final Widget child;

  const AnimatedGradientBackground({required this.child, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF7177F3),
            Color(0xFF7177F3),
            Color(0xFFF0F2FF),
            Color(0xFFF0F2FF),
            Color(0xFFF0F2FF),
            Color(0xFFF0F2FF),
            Color(0xFFF0F2FF),
            Color(0xFF7177F3),
          ],
        ),
      ),
      child: child,
    );
  }
}