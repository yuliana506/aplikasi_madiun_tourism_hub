import 'package:aplikasi_magang/common/styles/spacing_styles_sc.dart';
import 'package:aplikasi_magang/common/widgets/widgets_divider.dart/signup_form_divider.dart';
import 'package:aplikasi_magang/common/widgets/widgets_divider.dart/signup_sosial_button.dart';
import 'package:aplikasi_magang/features/authentication/controllers/signup/signup_controller.dart';
import 'package:aplikasi_magang/features/authentication/screens/SignUp/widgets/signup_button.dart';
import 'package:aplikasi_magang/features/authentication/screens/SignUp/widgets/signup_form.dart';
import 'package:aplikasi_magang/features/authentication/screens/SignUp/widgets/signup_header.dart';
import 'package:aplikasi_magang/features/authentication/screens/SignUp/widgets/signup_login.dart';
import 'package:aplikasi_magang/util/constants/sizes.dart';
import 'package:aplikasi_magang/util/helpers/helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';

class SignupScreens extends StatelessWidget {
  const SignupScreens({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = ChelperDictionary.isDarkMode(context);
    final controller = Get.put(SignupController());
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: SpacingStylesSc.spacingScreenVIew2,
          child: Column(
            children: [
              // signUp header
              CsignupHeader(dark: dark),
              const SizedBox(height: Csizes.defaultSpace),
              // social button login
              CsigngupSocialButton(),
              const SizedBox(height: Csizes.spaceBtwItems),
              // divider
              CdividerSignUp(dark: dark),
              const SizedBox(height: Csizes.spaceBtwItems),
              // form
              CsignupForm(dark: dark),
              const SizedBox(height: Csizes.spaceBtwItems),
              // tombol SignUp
              CsignUpButton(),

              const SizedBox(height: Csizes.spaceBtwSections),
              // Signup register
              CsignUpLogin(),
            ],
          ),
        ),
      ),
    );
  }
}
