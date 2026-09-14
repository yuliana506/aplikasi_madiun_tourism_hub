
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/constants/sizes.dart';
import 'package:aplikasi_magang/util/constants/text_string.dart';
import 'package:flutter/material.dart';

class Cdescripstionabout extends StatelessWidget {
  const Cdescripstionabout({
    super.key,
    required this.dark, required this.descriptionabout, 
  });

  final bool dark;
  final String descriptionabout;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          Ctext.titleDescriptionPlace,
          style: Theme.of(context).textTheme.headlineSmall!.apply(
            color: Ccolors.primary,
          ),
        ),
        const SizedBox(height: Csizes.spaceBtwtitle),
        Text(
          descriptionabout,
          style: Theme.of(context).textTheme.headlineSmall!.apply(
            color: dark ? Colors.white : Ccolors.darkGrey,
          ),
          maxLines: 10,
          textAlign: TextAlign.justify,
          overflow: TextOverflow.ellipsis,
          softWrap: true,
        ),
      ],
    );
  }
}