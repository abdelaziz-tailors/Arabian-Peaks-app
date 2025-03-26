import 'package:arabian_peaks_app/utils/custom_themes.dart';
import 'package:flutter/material.dart';
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          'Home Screen',
              style: titleSemiBold,
        ),
      ),
    );
  }
}
