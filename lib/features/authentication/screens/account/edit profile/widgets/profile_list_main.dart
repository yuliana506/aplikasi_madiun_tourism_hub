
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/constants/text_string.dart';
import 'package:aplikasi_magang/util/helpers/helper.dart';
import 'package:flutter/material.dart';

class CMainUserWidget extends StatelessWidget {
  const CMainUserWidget({
    super.key, required this.icon, required this.value, required this.title,
  });

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    final dark = ChelperDictionary.isDarkMode(context);
    return Row(
      children: [
        Icon(
          icon,
          color:dark? Colors.white : Ccolors.darkerGrey,
          size: 20,
        ),
        const SizedBox(width: 7),
        Text(
         title,
          style: Theme.of(context).textTheme.labelSmall
              ?.copyWith(fontWeight: FontWeight.w600, color: dark? Colors.white : Ccolors.darkerGrey),
        ),
        const Spacer(),
        Text(
          value,
          style: Theme.of(context).textTheme.labelSmall
              ?.copyWith(fontWeight: FontWeight.w300, color:dark? Colors.white : Ccolors.darkerGrey ),
        ),
      ],
    );
  }
}
