
import 'package:aplikasi_magang/features/authentication/screens/login/login_screens.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/constants/sizes.dart';
import 'package:aplikasi_magang/util/constants/text_string.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class CsignupHeader extends StatelessWidget {
  const CsignupHeader({
    super.key,
    required this.dark,
  });

  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: AlignmentGeometry.topLeft,
          child: IconButton(
            onPressed: () => Get.to(() =>  LoginScreens()),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            icon: Icon(
              Icons.arrow_back,
              size: Csizes.iconMd,
              weight: 12,
              color: dark ? Ccolors.accent : Ccolors.primary,
            ),
          ),
        ),
        const SizedBox(height: Csizes.spaceBtwItems),
        Text(
          Ctext.signUpTitle,
          style: Theme.of(
            context,
          ).textTheme.headlineLarge?.copyWith(color: Ccolors.primary),
        ),
        const SizedBox(height: Csizes.spaceBtwSections),
        Text(
          Ctext.signUpSubtitle,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            color: dark ? Ccolors.accent : Ccolors.darkGrey,
            fontSize: 14,
          ),
          maxLines: 2,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
