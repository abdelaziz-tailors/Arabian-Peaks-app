import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class MyImageWidget extends StatelessWidget {
  final String imageUrl;
  final String? errorImage;
  const MyImageWidget({super.key, required this.imageUrl, this.errorImage});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: CachedNetworkImage(
        imageUrl: imageUrl,
        width: 80,
        height: 80,
        fit: BoxFit.cover,
        placeholder: (context, url) {
          return Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Container(width: 80, height: 80, color: Colors.white),
          );
        },
        errorWidget: (context, url, error) {
          return Image.network(
            errorImage ??
                'https://developers.elementor.com/docs/assets/img/elementor-placeholder-image.png',
            fit: BoxFit.cover,
          );
        },
      ),
    );
  }
}
