import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const SandooqApp());
}

class SandooqApp extends StatelessWidget {
  const SandooqApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sandooq',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF121212),
        primaryColor: const Color(0xFFFF6B4A),
      ),
      home: const HomeScreen(),
    );
  }
}
