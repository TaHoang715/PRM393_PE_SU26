// lib/main.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'state/wallet_state.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => WalletState()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Momo Simulator PE',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFA00060),
          primary: const Color(0xFFA00060),
        ),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}
