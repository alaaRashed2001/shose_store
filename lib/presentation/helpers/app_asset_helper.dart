import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
mixin AppAssetHelper {
  static Widget svgImage(
      String? path_, {
        double? width,
        double? height,
        BoxFit fit = BoxFit.contain,
        Widget? placeholderBuilder,
        double opacity = 1,
      }) {
    String path = path_ ?? '';
    if (path.isEmpty) return SizedBox(width: width, height: height);

    return Opacity(
      opacity: opacity,
      child: SvgPicture.asset(
        path,
        width: width,
        height: height,
        fit: fit,

        placeholderBuilder: (context) =>errorImageBuilder,
        errorBuilder: (context, error, stackTrace) => errorImageBuilder,
      )

    );
  }

























  static Widget cachedImage(
    String? image, {
    double? width = double.infinity,
    double? height,
    Color? color,
    Widget? errorBuilder,
  }) {
    String image_ = image ?? '';

    return CachedNetworkImage(
      imageUrl: image_,
      width: width,
      fit: BoxFit.cover,
      height: height,
      color: color,
      errorWidget: (c, url, error) => errorBuilder ?? errorImageBuilder,
    );
  }

  static Widget get errorImageBuilder {
    return Padding(
      padding: EdgeInsets.all(6),
      // child: Image.asset( Assets.imageError),
      child: SizedBox(
        width: 50,
        height: 50,
        child: CircularProgressIndicator(),
      ),
    );
  }
}
