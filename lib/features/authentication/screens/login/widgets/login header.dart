
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/constants/sizes.dart';
import 'package:aplikasi_magang/util/constants/text_string.dart';
import 'package:flutter/material.dart';

class CLoginHeader extends StatelessWidget {
  const CLoginHeader({
    super.key,
    required this.dark,
  });

  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          Ctext.loginTitle,
          style: Theme.of(
            context,
          ).textTheme.headlineLarge?.copyWith(color: Ccolors.primary),
        ),
        const SizedBox(height: Csizes.spaceBtwSections),
        Text(
          Ctext.loginSubtitle,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            color: dark ? Ccolors.accent : Ccolors.darkGrey,
            fontSize: 14,
          ),
          maxLines: 2,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
