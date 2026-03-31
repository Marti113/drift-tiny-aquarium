import 'package:flutter/material.dart';

class AquaAtsumeApp extends StatelessWidget {
  const AquaAtsumeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aqua Atsume',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0D2A4A),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const Scaffold(body: Center(child: Text('Aqua Atsume'))),
    );
  }
}
