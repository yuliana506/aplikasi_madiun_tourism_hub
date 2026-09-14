import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:flutter/material.dart';

class ImageSetButton extends StatelessWidget {
  const ImageSetButton({super.key, required this.textbutton, required this.icon, required this.onTap});

 final String textbutton;
  final IconData icon;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
    onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: Ccolors.primary,
        side: BorderSide.none,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: Colors.white,
              ),
              const SizedBox(width: 10),
              Text(
                textbutton,
                style: Theme.of(context).textTheme.headlineSmall
                    ?.copyWith(color: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}