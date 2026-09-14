
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/helpers/helper.dart';
import 'package:flutter/material.dart';

class ClisttileAccount extends StatelessWidget {
  const ClisttileAccount({
    super.key, required this.title, required this.icon,  this.icontrail, required this.onTap,
  });

  final String title;
  final IconData icon;
  final IconData? icontrail;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dark = ChelperDictionary.isDarkMode(context);
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon , color: Ccolors.primary),
      title: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium!.apply(
          color: dark ? Colors.white : Ccolors.darkerGrey,
        ),
      ),
      trailing: Icon(
       icontrail,
        color: dark ? Colors.white : Ccolors.darkerGrey,
        size: 20,
      ),
      onTap: onTap,
    );
  }
}
