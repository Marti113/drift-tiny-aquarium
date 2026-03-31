import 'package:flutter/material.dart';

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
      home: const Scaffold(body: Center(child: Text('Drift: Tiny Aquarium'))),
    );
  }
}
