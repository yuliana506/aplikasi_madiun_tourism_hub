
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:flutter/material.dart';

class CbuttonPlace extends StatelessWidget {
  const CbuttonPlace({
    super.key, required this.buttonCaption,required this.onPressed,
  });

  final String buttonCaption;
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 29,
      child: ElevatedButton(
        onPressed:onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Ccolors.buttonPrimary,
          padding: EdgeInsets.only(top: 7, bottom: 7),
          side: BorderSide.none,
          shadowColor: Ccolors.secondary.withOpacity(0.5),
        ),
        child: Center(
          child: Text(
           buttonCaption,
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(
                  color: Ccolors.accent,
                  fontWeight: FontWeight.bold,
                ),
          ),
        ),
      ),
    );
  }
}
