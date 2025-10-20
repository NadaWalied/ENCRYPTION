import 'package:flutter/material.dart';
import 'package:untest/screens/caesar_cipher_screen.dart';
import 'package:untest/screens/vigenere_cipher_screen.dart';
import 'package:untest/screens/rail_fence_screen.dart';
import 'package:untest/widgets/cipher_button.dart';
import 'screens/gradient_background.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _showCipherDialog(BuildContext context, Widget cipherScreen) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          insetPadding: const EdgeInsets.all(16),
          backgroundColor: Colors.transparent,
          child: AnimatedGradientBackground(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white70, width: 2),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: SizedBox(
                  height: MediaQuery.of(context).size.height * 0.8,
                  child: cipherScreen,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedGradientBackground(
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Hi User\nChoose your cipher!",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF7177F3),
                      fontFamily: 'Poppins',
                    ),
                  ),
                  const SizedBox(height: 40),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      CipherButton(
                        title: "Caesar Cipher",
                        cipherScreen: const CaesarCipherScreen(),
                        showCipherDialog: _showCipherDialog,
                      ),
                      CipherButton(
                        title: "Vigenere Cipher",
                        cipherScreen: const VigenereCipherScreen(),
                        showCipherDialog: _showCipherDialog,
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  CipherButton(
                    title: "Rail Fence Cipher",
                    cipherScreen: const RailFenceCipherScreen(),
                    showCipherDialog: _showCipherDialog,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
