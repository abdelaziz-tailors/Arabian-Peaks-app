import 'package:arabian_peaks_app/core/shared/component/appbars/custom_app_bar.dart';
import 'package:arabian_peaks_app/core/widgets/custom_network_image.dart';
import 'package:flutter/material.dart';

class ViewImageScreen extends StatelessWidget {
  const ViewImageScreen({super.key, required this.image});
  final String image;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(showIcon: true),
      body: CustomNetworkImage(
        url: image,
        height: double.infinity,
        width: double.infinity,
        radius: 0,
        fit: BoxFit.contain,
      ),
    );
  }
}
