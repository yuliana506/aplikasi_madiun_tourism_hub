
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/constants/sizes.dart';
import 'package:aplikasi_magang/util/helpers/helper.dart';
import 'package:flutter/material.dart';

class ClocationPlace extends StatelessWidget {
  const ClocationPlace({
    super.key, required this.location, required this.icon,
  });

  final String location;
  final IconData icon;
  

  @override
  Widget build(BuildContext context) {
    final dark = ChelperDictionary.isDarkMode(context);
    return Row(
      children: [
        Icon(
          icon,
          color: dark ? Ccolors.borderPrimary : Ccolors.grey,
          size: Csizes.iconSm,
        ),
        const SizedBox(width: 7),
        Text(
          location,
          style: Theme.of(context).textTheme.labelLarge!
              .apply(
                color: dark
                    ? Ccolors.borderPrimary
                    : Ccolors.grey,
              ),
        ),
      ],
    );
  }
}
