
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/constants/sizes.dart';
import 'package:flutter/material.dart';

class CcategoriesWidgets extends StatelessWidget {
  const CcategoriesWidgets({
    super.key,
    required this.title,
    this.onPressed,
    this.isSelected = false,
  });

  final String title;
  final VoidCallback? onPressed;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: Csizes.spaceCategories),
      child: TextButton(
        onPressed: () {
          print('sudah dipencet');
        },
        style: ButtonStyle(
          foregroundColor: WidgetStateProperty.resolveWith<Color>((states) {
            if (states.contains(WidgetState.hovered) || isSelected) {
              return Ccolors.buttonPrimary;
            }
            return Ccolors.buttonDisabled;
          }),
          textStyle: WidgetStateProperty.resolveWith<TextStyle>((states) {
            final baseStyle =
                Theme.of(context).textTheme.titleSmall ?? const TextStyle();
            if (states.contains(WidgetState.hovered) || isSelected) {
              return baseStyle.copyWith(fontWeight: FontWeight.bold);
            }
            return baseStyle.copyWith(fontWeight: FontWeight.normal);
          }),
        ),
        child: Center(
          child: Text(title),
        ),
      ),
    );
  }
}
