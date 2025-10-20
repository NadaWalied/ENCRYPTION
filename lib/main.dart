import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untest/screens/splash_screen.dart';
import 'cubit/encryption/encrypt_cubit.dart';
import 'home_screen.dart';

void main() {
  runApp(
    BlocProvider(
      create: (context) => EncryptionCubit(),
      child: const EncryptionApp(),
    ),
  );
}

class EncryptionApp extends StatelessWidget {
  const EncryptionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
        initialRoute: '/',
        routes: {
          '/': (context) =>  SplashScreen(),
          '/HomeScreen': (context) =>  HomeScreen(),
        },
    );
  }
}
