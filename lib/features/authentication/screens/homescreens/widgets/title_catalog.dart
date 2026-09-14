
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:flutter/material.dart';

class CtitleCatalog extends StatelessWidget {
  const CtitleCatalog({
    super.key,
    required this.title,
     this.smallSizes = false,
     this.maxLines = 2,
    this.textAlign = TextAlign.left,
  });

  final String title;
  final bool smallSizes;
  final int maxLines;
  final TextAlign? textAlign;
  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: smallSizes? Theme.of(
        context,
      ).textTheme.labelSmall!.apply(color: Ccolors.white) : Theme.of(
        context,
      ).textTheme.labelSmall!.apply(color: Ccolors.white),
      maxLines: maxLines,
      overflow: TextOverflow.ellipsis,
      textAlign: textAlign,
      
    );
  }
}
