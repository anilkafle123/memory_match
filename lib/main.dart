import 'package:flutter/material.dart';
import 'game_screen.dart';

void main() {
  runApp(MemoryMatchApp());
}

class MemoryMatchApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Memory Match',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7F77DD),
        ),
        useMaterial3: true,
      ),
      home: GameScreen(),
    );
  }
}
