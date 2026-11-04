import 'package:aplikasi_magang/common/styles/spacing_styles_sc.dart';
import 'package:aplikasi_magang/features/authentication/controllers/forgot_password/forgot_password_controller.dart';
import 'package:aplikasi_magang/features/authentication/screens/login/login_screens.dart';
import 'package:aplikasi_magang/features/authentication/screens/resetpassword/reset_screens.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/constants/sizes.dart';
import 'package:aplikasi_magang/util/constants/text_string.dart';
import 'package:aplikasi_magang/util/helpers/helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/utils.dart';

class ForgetScreens extends StatelessWidget {
  const ForgetScreens({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ForgotPasswordController());
    final dark = ChelperDictionary.isDarkMode(context);
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: SpacingStylesSc.spacingScreenVIew2,
          child: Column(
            children: [
              // forget header
              Column(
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
                    Ctext.forgetTitle,
                    style: Theme.of(
                      context,
                    ).textTheme.headlineLarge?.copyWith(color: Ccolors.primary),
                  ),
                  const SizedBox(height: Csizes.spaceBtwSections),
                  Text(
                    Ctext.forgetSubtitle,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: dark ? Ccolors.accent : Ccolors.darkGrey,
                      fontSize: 14,
                    ),
                    maxLines: 2,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
              const SizedBox(height: Csizes.defaultSpace),
              // Form email
              Form(
                key: controller.forgotFormKey,
                child: TextFormField(
                  controller: controller.email,
                  validator: (v) => GetUtils.isEmail(v?.trim() ?? '') ? null : 'email tidak valid',
                  decoration: InputDecoration(
                    labelText: Ctext.emailForm,
                    filled: true,
                    fillColor: dark ? Ccolors.black : Ccolors.accent,
                    border: const OutlineInputBorder(borderSide: BorderSide.none),
                    // Border saat kursor berada di dalam input (Fokus)
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(
                        color: Ccolors.primary,
                        width: 2.0,
                      ),
                    ),
                    // Border saat input aktif tapi tidak fokus (Opsional)
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: Csizes.spaceBtwItems),
              // button submit
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: controller.sendOtp,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Ccolors.buttonPrimary,
                    padding: EdgeInsets.only(top: 18, bottom: 18),
                    side: BorderSide.none,
                    elevation: 8,
                    shadowColor: Ccolors.secondary.withOpacity(0.5),
                  ),
                  child: Center(
                    child: Text(
                      Ctext.forgetButtonCaption,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Ccolors.accent,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
