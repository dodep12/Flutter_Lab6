import 'dart:math';
import 'package:flutter/material.dart';
import '../models/flag_item.dart';
import '../widgets/flag_card.dart';
import '../widgets/flag_controls.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<FlagItem> _flags = const [
    FlagItem(countryName: 'Россия', imagePath: 'assets/images/flag_of_russia.png'),
    FlagItem(countryName: 'Германия', imagePath: 'assets/images/flag_of_germany.png'),
    FlagItem(countryName: 'США', imagePath: 'assets/images/flag_of_usa.png'),
  ];

  int _currentIndex = 0;
  final Random _random = Random();

  void _pickRandomFlag() {
    setState(() {
      int newIndex;
      do {
        newIndex = _random.nextInt(_flags.length);
      } while (newIndex == _currentIndex && _flags.length > 1);
      _currentIndex = newIndex;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF1A237E),
              Color(0xFF4A148C),
              Color(0xFF880E4F),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Угадай флаг',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 32),
              FlagCard(flag: _flags[_currentIndex]),
              const SizedBox(height: 40),
              FlagControls(onNextFlag: _pickRandomFlag),
            ],
          ),
        ),
      ),
    );
  }
}