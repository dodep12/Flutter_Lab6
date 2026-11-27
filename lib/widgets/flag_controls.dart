import 'package:flutter/material.dart';

class FlagControls extends StatelessWidget {
  final VoidCallback onNextFlag;

  const FlagControls({super.key, required this.onNextFlag});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onNextFlag,
      icon: const Icon(Icons.shuffle),
      label: const Text('Случайный флаг'),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        textStyle: const TextStyle(fontSize: 18),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
      ),
    );
  }
}