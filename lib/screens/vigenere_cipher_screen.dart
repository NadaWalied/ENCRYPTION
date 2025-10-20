import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../cubit/encryption/encrypt_cubit.dart';
import '../../cubit/encryption/encrypt_state.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_textField.dart';
import 'gradient_background.dart';

class VigenereCipherScreen extends StatefulWidget {
  const VigenereCipherScreen({super.key});

  @override
  State<VigenereCipherScreen> createState() => _VigenereCipherScreenState();
}

class _VigenereCipherScreenState extends State<VigenereCipherScreen> {
  final TextEditingController textController = TextEditingController();
  final TextEditingController keyController = TextEditingController();
  String localResult = '';

  @override
  void dispose() {
    textController.dispose();
    keyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => EncryptionCubit(),
      child: AnimatedGradientBackground(
        child: SafeArea(
          child: BlocBuilder<EncryptionCubit, EncryptionState>(
            builder: (context, state) {
              final cubit = EncryptionCubit.get(context);
              final displayedResult = state.resultText.isNotEmpty
                  ? state.resultText
                  : localResult;

              return SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Align(
                      alignment: Alignment.topLeft,
                      child: IconButton(
                        icon: const Icon(
                          Icons.arrow_back_ios_new_rounded,
                          color: Colors.white,
                          size: 28,
                        ),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),

                    const SizedBox(height: 10),

                    const Text(
                      "Vigenère Cipher",
                      style: TextStyle(
                        color: Color(0xFFF0F2FF),

                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.3,
                      ),
                    ),

                    const SizedBox(height: 30),

                    CustomTextField(
                      controller: textController,
                      hint: "Enter Text",
                    ),
                    const SizedBox(height: 20),

                    CustomTextField(
                      controller: keyController,
                      hint: "Enter Key",
                    ),

                    const SizedBox(height: 30),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        CustomButton(
                          text: "Encrypt",
                          onPressed: () {
                            setState(() {
                              localResult = cubit.vigenereEncrypt(
                                textController.text,
                                keyController.text,
                              );
                            });
                          },
                        ),
                        CustomButton(
                          text: "Decrypt",
                          onPressed: () {
                            setState(() {
                              localResult = cubit.vigenereDecrypt(
                                textController.text,
                                keyController.text,
                              );
                            });
                          },
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),
                    const Text(
                      "Result:",
                      style: TextStyle(
                        color: Color(0xFF7177F3),
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.3,
                      ),
                    ),
                    const SizedBox(height: 10),

                    if (state.loading)
                      const Center(
                          child: CircularProgressIndicator(color: Colors.white))
                    else
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFF7177F3), // ملون وواضح
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        child: Text(
                          displayedResult.isEmpty
                              ? "No result yet"
                              : displayedResult,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.white70,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
