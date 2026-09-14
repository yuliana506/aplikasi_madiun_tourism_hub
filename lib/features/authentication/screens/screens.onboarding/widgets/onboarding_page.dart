import 'package:aplikasi_magang/util/constants/sizes.dart';
import 'package:flutter/material.dart';

class OnBoardingPage extends StatelessWidget {
  const OnBoardingPage({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
  });

  final String image, title, subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Csizes.defaultSpace),
      child: Column(
        children: [
          const SizedBox(height: 100),
          Image(width: 297, height: 301, image: AssetImage(image)),
          const SizedBox(height: 95),
          SizedBox(
            width: 321,
            child: Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.headlineLarge?.copyWith(color: Color(0xFF389E0D)),

              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: 321,
            child: Text(
              subtitle,
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w100),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
