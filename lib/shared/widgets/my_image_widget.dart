import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class MyImageWidget extends StatelessWidget {
  final String imageUrl;
  const MyImageWidget({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: CachedNetworkImage(
        imageUrl: imageUrl,
        width: 80,
        height: 80,
        fit: BoxFit.cover,
        // عند تحميل الصورة
        placeholder: (context, url) {
          return Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Container(
              width: 80,
              height: 80,
              color: Colors.white,
            ),
          );
        },
        // عند حدوث خطأ في تحميل الصورة
        errorWidget: (context, url, error) {
          return Icon(
            Icons.error,
            color: Colors.red,
            size: 80, // حجم الأيقونة في حالة الخطأ
          );
        },
      ),
    );
  }
}
