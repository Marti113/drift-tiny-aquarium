import 'package:flutter/material.dart';
import 'ui/screens/main_shell.dart';

class DriftTinyAquariumApp extends StatelessWidget {
  const DriftTinyAquariumApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Drift: Tiny Aquarium',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0D2A4A),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const MainShell(),
    );
  }
}
