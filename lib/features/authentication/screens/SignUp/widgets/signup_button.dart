import 'package:aplikasi_magang/features/authentication/controllers/signup/signup_controller.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/constants/text_string.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';

class CsignUpButton extends StatelessWidget {
 
  CsignUpButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SignupController>();
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () => controller.signup(),

        style: ElevatedButton.styleFrom(
          backgroundColor: Ccolors.buttonPrimary,
          padding: EdgeInsets.only(top: 18, bottom: 18),
          side: BorderSide.none,
          elevation: 8,
          shadowColor: Ccolors.secondary.withOpacity(0.5),
        ),
        child: Center(
          child: Text(
            Ctext.signUpButtonCaption,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Ccolors.accent,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
