
import 'package:aplikasi_magang/features/authentication/screens/SignUp/signup_screens.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/constants/text_string.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class CloginSignup extends StatelessWidget {
  const CloginSignup({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          Ctext.logincaption1,
          style: Theme.of(
            context,
          ).textTheme.titleSmall?.copyWith(fontSize: 14),
        ),
        const SizedBox(width: 2),
        TextButton(
          onPressed: () => Get.to(() => const SignupScreens()),
          child: Text(
            Ctext.logincaption2,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontSize: 14,
              color: Ccolors.primary,
            ),
          ),
        ),
      ],
    );
  }
}
