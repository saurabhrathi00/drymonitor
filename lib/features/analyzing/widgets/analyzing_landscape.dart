import 'package:flutter/material.dart';

class AnalyzingLandscape extends StatelessWidget {
  const AnalyzingLandscape({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Image.asset(
        'assets/images/landscape.png',
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
      ),
    );
  }
}
