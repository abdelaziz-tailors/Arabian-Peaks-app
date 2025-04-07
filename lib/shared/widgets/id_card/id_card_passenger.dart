import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class IDCard extends StatelessWidget {
  final String imageUrlIdFront;
  final String imageUrlIdBack;

  const IDCard({
    super.key, required this.imageUrlIdFront, required this.imageUrlIdBack,

  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        children: [
          Positioned.directional(
            top: 10,
            start: 5,
            textDirection:  Directionality.of(context),
            child: Container(
              height: 50,
              width: 50,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color:const Color(0xffD9D9DE),
                  image: DecorationImage(
                      fit: BoxFit.contain,
                      image: CachedNetworkImageProvider(imageUrlIdFront)
                  )
              ),
            ),
          ),
          Positioned.directional(
            textDirection:  Directionality.of(context),
            top: 35,
            start: 35,
            child: Container(
              height: 50,
              width: 50,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color:const Color(0xffD9D9DE),
                  image: DecorationImage(
                      fit: BoxFit.contain,
                      image: CachedNetworkImageProvider(imageUrlIdBack)
                  )
              ),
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
            imageUrlIdFront: 'https://media.istockphoto.com/id/691286862/vector/flat-man-driver-license-plastic-card-template-id-card-vector-illustration.jpg?s=612x612&w=0&k=20&c=c-tDqF5B4t2i_eoJXwWsUK05q8ORuLmRbeCa7weLtGc=',
            imageUrlIdBack: 'https://media.istockphoto.com/id/691286862/vector/flat-man-driver-license-plastic-card-template-id-card-vector-illustration.jpg?s=612x612&w=0&k=20&c=c-tDqF5B4t2i_eoJXwWsUK05q8ORuLmRbeCa7weLtGc=',
          ),
        ),
      ),
    );
  }
}
