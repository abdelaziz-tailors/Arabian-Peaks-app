import 'package:arabian_peaks_app/core/widgets/custom_network_image.dart';
import 'package:flutter/material.dart';

class IDCard extends StatelessWidget {
  final String imageUrlIdFront;
  final String imageUrlIdBack;

  const IDCard({
    super.key,
    required this.imageUrlIdFront,
    required this.imageUrlIdBack,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        children: [
          Positioned.directional(
            top: 10,
            start: 5,
            textDirection: Directionality.of(context),
            child: CustomNetworkImage(
              url: imageUrlIdBack,
              width: 50,
              height: 50,
              radius: 8,
              errorImage:
                  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT0AYbE37Qb1dWVQ8Az11v6FXD7xu568nAN6w&s',
            ),
          ),
          Positioned.directional(
            textDirection: Directionality.of(context),
            top: 35,
            start: 35,
            child: CustomNetworkImage(
              url: imageUrlIdFront,
              width: 50,
              height: 50,
              radius: 8,
              errorImage:
                  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT0AYbE37Qb1dWVQ8Az11v6FXD7xu568nAN6w&s',
            ),
          ),
        ],
      ),
    );
  }
}

// Example Usage
class IDCardExample extends StatelessWidget {
  const IDCardExample({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: Center(
          child: IDCard(
            imageUrlIdFront:
                'https://media.istockphoto.com/id/691286862/vector/flat-man-driver-license-plastic-card-template-id-card-vector-illustration.jpg?s=612x612&w=0&k=20&c=c-tDqF5B4t2i_eoJXwWsUK05q8ORuLmRbeCa7weLtGc=',
            imageUrlIdBack:
                'https://media.istockphoto.com/id/691286862/vector/flat-man-driver-license-plastic-card-template-id-card-vector-illustration.jpg?s=612x612&w=0&k=20&c=c-tDqF5B4t2i_eoJXwWsUK05q8ORuLmRbeCa7weLtGc=',
          ),
        ),
      ),
    );
  }
}
