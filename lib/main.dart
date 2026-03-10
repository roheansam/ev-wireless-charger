import 'package:flutter/material.dart';
import 'pages/home_screen.dart';
import 'themes/app_theme.dart';

void main() {
  runApp(const NexVoltApp());
}

class NexVoltApp extends StatelessWidget {
  const NexVoltApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NexVolt Charger',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      home: const HomeScreen(),
    );
  }
}