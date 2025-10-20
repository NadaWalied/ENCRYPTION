import 'package:flutter/material.dart';

class CipherButton extends StatelessWidget {
  final String title;
  final Widget cipherScreen;
  final void Function(BuildContext, Widget) showCipherDialog;

  const CipherButton({
    super.key,
    required this.title,
    required this.cipherScreen,
    required this.showCipherDialog,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 150,
      height: 55,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF7177F3),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          elevation: 5,
        ),
        onPressed: () => showCipherDialog(context, cipherScreen),
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 16,
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontFamily: 'Poppins',
          ),
        ),
      ),
    );
  }
}
