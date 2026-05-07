import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class CustomNetworkImage extends StatelessWidget {
  const CustomNetworkImage({
    super.key,
    required this.url,
    this.width,
    this.height,
    this.radius,
    this.fit,
    this.loadingSize,
    this.withLoading = true,
    this.blurColor,
    this.errorImage,
  });
  final String url;
  final double? width, height, loadingSize;
  final dynamic radius;
  final BoxFit? fit;
  final bool withLoading;
  final Color? blurColor;
  final String? errorImage;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CachedNetworkImage(
          fit: fit ?? BoxFit.fill,
          height: height ?? 102,
          width: width ?? 102,
          imageUrl: url,
          errorWidget:
              (_, _, _) =>
                  errorImage != null
                      ? ClipRRect(
                        borderRadius: BorderRadius.circular(
                          radius is num ? radius.toDouble() : 12,
                        ),
                        child: Image.network(
                          errorImage!,
                          height: height ?? 102,
                          width: width ?? 102,
                          fit: fit ?? BoxFit.contain,
                        ),
                      )
                      : const ClipOval(child: Icon(Icons.error)),
          progressIndicatorBuilder:
              withLoading
                  ? (context, url, progress) => SizedBox(
                    width: (loadingSize ?? 170) + 10,
                    child: const Center(child: CircularProgressIndicator()),
                  )
                  : null,
          imageBuilder:
              (_, imageProvider) => Container(
                padding: EdgeInsets.zero,
                margin: EdgeInsets.zero,
                width: width ?? 148,
                height: height ?? 131,
                decoration: BoxDecoration(
                  borderRadius:
                      radius is BorderRadiusGeometry
                          ? radius
                          : BorderRadius.circular(
                            radius is int ? radius.toDouble() : 8,
                          ),
                  image: DecorationImage(
                    image: imageProvider,
                    fit: fit ?? BoxFit.fill,
                  ),
                ),
              ),
        ),
        if (blurColor != null)
          Container(
            height: height,
            width: width,
            decoration: BoxDecoration(color: blurColor, borderRadius: radius),
          ),
      ],
    );
  }
}
