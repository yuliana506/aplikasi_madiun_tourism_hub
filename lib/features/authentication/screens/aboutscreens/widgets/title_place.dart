import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/helpers/helper.dart';
import 'package:flutter/material.dart';

class CtitlePlace extends StatelessWidget {
  const CtitlePlace({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final dark = ChelperDictionary.isDarkMode(context);
    return Text(
      title,
      style: Theme.of(context).textTheme.headlineMedium!.apply(
        color: dark ? Colors.white : Ccolors.darkGrey,
      ),
      maxLines: 2,
      textAlign: TextAlign.justify,
      overflow: TextOverflow.ellipsis,
      softWrap: true,
    );
  }
}
