import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:flutter/material.dart';

class InfoColumn extends StatelessWidget {
  const InfoColumn({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Ccolors.primary, size: 22,),
        const SizedBox(height: 4,),
        Text(label, style: const TextStyle(fontSize: 11, color: Ccolors.grey),),
        const SizedBox(height: 2,),
        Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),)
      ],
    );
  }
}
