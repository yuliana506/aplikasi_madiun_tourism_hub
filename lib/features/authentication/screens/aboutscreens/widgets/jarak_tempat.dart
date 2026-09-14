import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:flutter/material.dart';

class CjarakPlace extends StatelessWidget {
  const CjarakPlace({
    super.key, required this.icon, required this.jarak,
  });

  final IconData icon;
  final String jarak;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Ccolors.info, size: 24),
        const SizedBox(width: 5),
        Text(
          jarak,
          style: Theme.of(context).textTheme.headlineSmall!
              .apply(color: Ccolors.info),
        ),
      ],
    );
  }
}
