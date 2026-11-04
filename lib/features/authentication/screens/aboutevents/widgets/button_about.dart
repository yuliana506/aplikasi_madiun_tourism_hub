import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:flutter/material.dart';

class CaboutEvent extends StatelessWidget {
  const CaboutEvent({super.key, required this.onTap});

  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: Ccolors.buttonPrimary,
        padding: EdgeInsets.zero,
        side: BorderSide.none,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),

        elevation: 8,
        shadowColor: Ccolors.secondary.withOpacity(0.5),
      ),
      child: Center(
        child: Text(
          'Close',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: Ccolors.accent,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
