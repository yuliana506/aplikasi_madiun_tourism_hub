import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:flutter/material.dart';

class MiniCircleButton extends StatelessWidget {
  const MiniCircleButton({super.key, required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Ccolors.black,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Padding(padding: const EdgeInsets.all(12), child: Icon(icon, color: Colors.white,),),
      ),
    );
  }
}
