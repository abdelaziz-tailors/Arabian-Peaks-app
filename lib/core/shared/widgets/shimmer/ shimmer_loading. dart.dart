import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerLoading extends StatefulWidget {
  const ShimmerLoading({super.key});

  @override
  State<ShimmerLoading> createState() => _ShimmerLoadingState();
}

class _ShimmerLoadingState extends State<ShimmerLoading> {
  double _radius1 = 15;
  double _radius2 = 13;
  double _radius3 = 11;
  double _radius4 = 9;
  late Timer _timer; // Declare a timer

  @override
  void initState() {
    super.initState();
    _startAnimation();
  }

  void _startAnimation() {
    // Start a periodic timer
    _timer = Timer.periodic(const Duration(milliseconds: 500), (timer) {
      if (mounted) {  // Check if the widget is still mounted before calling setState
        setState(() {
          _radius1 = _radius1 == 15 ? 13 : 15;
          _radius2 = _radius2 == 13 ? 11 : 13;
          _radius3 = _radius3 == 11 ? 9 : 11;
          _radius4 = _radius4 == 9 ? 7 : 9;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();  // Cancel the timer when the widget is disposed
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildAnimatedCircle(_radius1),
              const SizedBox(width: 8),
              _buildAnimatedCircle(_radius2),
              const SizedBox(width: 8),
              _buildAnimatedCircle(_radius3),
              const SizedBox(width: 8),
              _buildAnimatedCircle(_radius4),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAnimatedCircle(double radius) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
      width: radius * 2,
      height: radius * 2,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
    );
  }
}
