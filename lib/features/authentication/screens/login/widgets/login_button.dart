
import 'package:aplikasi_magang/bottom_navigation.dart';
import 'package:aplikasi_magang/features/authentication/controllers/login/login_controller.dart';
import 'package:aplikasi_magang/features/authentication/screens/SignUp/signup_screens.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/constants/text_string.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CloginButton extends StatelessWidget {
   CloginButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
      final controller = Get.find<LoginController>(); 

    
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () => controller.emailandPasswordSignIn(),
        style: ElevatedButton.styleFrom(
          backgroundColor: Ccolors.buttonPrimary,
          padding: EdgeInsets.only(top: 18, bottom: 18),
          side: BorderSide.none,
          elevation: 8,
          shadowColor: Ccolors.secondary.withOpacity(0.5),
        ),
        child: Center(
          child: Text(
            Ctext.loginButtonCaption,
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
