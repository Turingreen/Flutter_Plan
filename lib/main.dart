// lib/main.dart
import 'package:flutter/material.dart';
import 'package:flutter_plan/awesomeSnackbar.dart';
import 'package:flutter_plan/theme/app_theme.dart';
import 'package:flutter_plan/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Travel App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const HomeScreen(),
    );
  }
}