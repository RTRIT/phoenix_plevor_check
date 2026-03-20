import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:phoenix_plevor_check/generated/assets.dart';

class AppCachedNetworkImage extends StatelessWidget {
  const AppCachedNetworkImage(
      {super.key, required this.imageUrl, this.width, this.height, this.fit});

  final String imageUrl;
  final double? width;
  final double? height;
  final BoxFit? fit;

  @override
  Widget build(BuildContext context) {
    if (imageUrl.isEmpty) {
      return Image.asset(
        Assets.imageNoImages,
        width: width,
        height: height,
        fit: BoxFit.cover,
      );
    }
    return CachedNetworkImage(
        imageUrl: imageUrl,
        width: width,
        height: height,
        fit: fit,
        errorWidget: (context, url, error) {
          return Image.asset(
            Assets.imageNoImages,
            width: width,
            height: height,
            fit: BoxFit.cover,
          );
        },
        placeholder: (context, url) {
          return Image.asset(
            Assets.imageNoImages,
            width: width,
            height: height,
            fit: BoxFit.cover,
          );
        });
  }
}
