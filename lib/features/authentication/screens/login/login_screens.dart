import 'package:aplikasi_magang/common/styles/spacing_styles.dart';
import 'package:aplikasi_magang/common/widgets/widgets_divider.dart/form_divider.dart';
import 'package:aplikasi_magang/common/widgets/widgets_divider.dart/sosial_button.dart';
import 'package:aplikasi_magang/features/authentication/screens/login/widgets/login%20header.dart';
import 'package:aplikasi_magang/features/authentication/screens/login/widgets/login_button.dart';
import 'package:aplikasi_magang/features/authentication/screens/login/widgets/login_form.dart';
import 'package:aplikasi_magang/features/authentication/screens/login/widgets/login_signup.dart';
import 'package:aplikasi_magang/util/constants/sizes.dart';
import 'package:aplikasi_magang/util/helpers/helper.dart';
import 'package:flutter/material.dart';

class LoginScreens extends StatelessWidget {
   
  const LoginScreens({super.key}) ;
   
  

  @override
  Widget build(BuildContext context) {
    final dark = ChelperDictionary.isDarkMode(context);
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: CspacingStyles.spacingScreenVIew,
          child: Column(
            children: [
              // login header
              CLoginHeader(dark: dark),
              const SizedBox(height: Csizes.defaultSpace),
              // social button login
              CsocialButtonLogin(),
              // divider
              const SizedBox(height: Csizes.spaceBtwItems),
              CdividerLogin(dark: dark),
              const SizedBox(height: Csizes.spaceBtwItems),
              //  Form
              CloginForm(dark: dark),
              const SizedBox(height: Csizes.spaceBtwScreens),
              // tombol login
              CloginButton(),
              const SizedBox(height: Csizes.spaceBtwSections),
              // caption bawah
              CloginSignup(),
            ],
          ),
        ),
      ),
    );
  }
}
