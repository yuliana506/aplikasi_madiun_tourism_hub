import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/constants/sizes.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class CimageEvent extends StatelessWidget {
  const CimageEvent({
    super.key,
    required this.image,
    this.fit =BoxFit.cover,
    this.isNetworkImage =true,
    this.applyImageRadius =true,
    this.borderRadius = Csizes.borderRadiusXl,
  });

  final String image;
  final BoxFit? fit;
  final bool isNetworkImage;
  final bool applyImageRadius;
  final double borderRadius;
  static const String _placeholderAsset = 'assets/images/banner_event_dummy.png';

  @override
  Widget build(BuildContext context) {
    final isNetwork = image.startsWith('http');
    return ClipRRect(
      borderRadius: applyImageRadius ? BorderRadius.circular(borderRadius) : BorderRadius.zero,
      child: isNetwork
          ? CachedNetworkImage(
              imageUrl: image,
              fit: fit,
              errorWidget: (context, url, error) => Image.asset(_placeholderAsset, fit: fit),
              placeholder: (context, url) => Center(
                child: SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(strokeWidth: 2, color: Ccolors.primary),
                ),
              ),
            )
          : Image.asset(image.isNotEmpty ? image : _placeholderAsset, fit: fit),
    );
  }
}
