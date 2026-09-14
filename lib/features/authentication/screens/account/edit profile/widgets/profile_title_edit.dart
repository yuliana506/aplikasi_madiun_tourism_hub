
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/constants/text_string.dart';
import 'package:aplikasi_magang/util/helpers/helper.dart';
import 'package:flutter/material.dart';

class CprofileTitleEdit extends StatelessWidget {
  const CprofileTitleEdit({
    super.key, required this.title, required this.icon, required this.onPressed,
  });

  final String title;
  final IconData? icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final dark = ChelperDictionary.isDarkMode(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleSmall
              ?.copyWith(
                color: dark? Colors.white : Ccolors.primary,
                fontWeight: FontWeight.bold,
              ),
        ),
        IconButton(
          onPressed: onPressed,
          icon: Icon(icon),
            color: dark? Colors.white : Ccolors.primary,
          )
        
      ],
    );
  }
}
