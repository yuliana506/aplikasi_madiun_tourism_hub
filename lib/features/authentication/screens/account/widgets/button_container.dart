import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/helpers/helper.dart';
import 'package:flutter/material.dart';

class CbuttonContainer extends StatelessWidget {
  const CbuttonContainer({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.colorIcon, 
    required this.onPressed,
  });

  final Color colorIcon;
  final IconData? icon;
  final String title;
  final String subtitle;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final dark = ChelperDictionary.isDarkMode(context);
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: 78,
        width: 177,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: dark? Ccolors.darkerGrey : Ccolors.accent,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(icon, color: colorIcon, size: 30),
            const SizedBox(width: 9),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: Theme.of(
                    context,
                  ).textTheme.labelMedium!.apply(color: Ccolors.buttonDisabled),
                  maxLines: 1,
                  textAlign: TextAlign.start,
                ),
                const SizedBox(width: 2),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodyMedium!.apply(
                    color: dark ? Colors.white : Ccolors.dark,
                    fontWeightDelta: 2,
                  ),
                  textAlign: TextAlign.start,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
