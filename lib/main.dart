import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const GuessFlagApp());
}

class GuessFlagApp extends StatelessWidget {
  const GuessFlagApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Угадай флаг',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Roboto',
      ),
      home: const HomeScreen(),
    );
  }
}