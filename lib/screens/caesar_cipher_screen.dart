import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../cubit/encryption/encrypt_cubit.dart';
import '../../cubit/encryption/encrypt_state.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_textField.dart';
import 'gradient_background.dart';

class CaesarCipherScreen extends StatefulWidget {
  const CaesarCipherScreen({super.key});

  @override
  State<CaesarCipherScreen> createState() => _CaesarCipherScreenState();
}

class _CaesarCipherScreenState extends State<CaesarCipherScreen> {
  final TextEditingController textController = TextEditingController();
  final TextEditingController shiftController = TextEditingController();
  String localResult = '';
  List<String> breakResults = [];

  @override
  void dispose() {
    textController.dispose();
    shiftController.dispose();
    super.dispose();
  }

  void _performCaesarBreak(EncryptionCubit cubit) {
    setState(() {
      localResult = '';
      breakResults = [];
    });

    dynamic raw;
    try {
      raw = cubit.caesarBreak(textController.text);
    } catch (e) {
      raw = null;
    }

    if (raw == null) {
      return;
    }

    final List<String> normalized = [];
    if (raw is List<String>) {
      normalized.addAll(raw);
    } else if (raw is List) {
      for (final item in raw) {
        if (item is Map) {
          if (item.containsKey('shift') && item.containsKey('plain')) {
            normalized.add('Shift=${item['shift']}: ${item['plain']}');
          } else if (item.containsKey('text')) {
            normalized.add(item['text'].toString());
          } else {
            normalized.add(item.toString());
          }
        } else {
          normalized.add(item.toString());
        }
      }
    } else {
      normalized.add(raw.toString());
    }
    setState(() {
      breakResults = normalized;
    });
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
              final displayedResult =
              state.resultText.isNotEmpty ? state.resultText : localResult;
              final canBreak = shiftController.text.trim().isEmpty;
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
                      "Caesar Cipher",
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
                      controller: shiftController,
                      hint: "Enter Shift Value (optional)",
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 30),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        CustomButton(
                          text: "Encrypt",
                          onPressed: () {
                            final shift = int.tryParse(shiftController.text) ?? 0;
                            setState(() {
                              localResult =
                                  cubit.caesarEncrypt(textController.text, shift);
                              breakResults = [];
                            });

                            cubit.changeAlgorithm('Caesar Cipher');
                          },
                        ),
                        CustomButton(
                          text: "Decrypt",
                          onPressed: () {
                            final shift = int.tryParse(shiftController.text) ?? 0;
                            setState(() {
                              localResult =
                                  cubit.caesarDecrypt(textController.text, shift);
                              breakResults = [];
                            });
                            cubit.changeAlgorithm('Caesar Cipher');
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    CustomButton(
                      text: "Break",
                      onPressed: canBreak
                          ? () {
                        _performCaesarBreak(cubit);
                      }
                          : null,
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
                          color: const Color(0xFF7177F3),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        child: Text(
                          displayedResult.isEmpty ? "No result yet" : displayedResult,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.white70,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    if (breakResults.isNotEmpty) ...[
                      const SizedBox(height: 20),
                      const Text(
                        "Break Results:",
                        style: TextStyle(
                          color: Color(0xFF7177F3),
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.3,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFF7177F3),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: breakResults
                              .map(
                                (e) => Padding(
                              padding:
                              const EdgeInsets.symmetric(vertical: 4),
                              child: Text(
                                e,
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          )
                              .toList(),
                        ),
                      ),
                    ],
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
