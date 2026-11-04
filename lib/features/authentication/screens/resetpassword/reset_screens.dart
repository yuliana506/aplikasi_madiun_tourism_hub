import 'package:aplikasi_magang/common/styles/spacing_styles_sc.dart';
import 'package:aplikasi_magang/features/authentication/controllers/forgot_password/forgot_password_controller.dart';
import 'package:aplikasi_magang/features/authentication/screens/login/login_screens.dart';
import 'package:aplikasi_magang/features/authentication/screens/otpscreens/otp_screens.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/constants/sizes.dart';
import 'package:aplikasi_magang/util/constants/text_string.dart';
import 'package:aplikasi_magang/util/helpers/helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

class ResetScreens extends StatelessWidget {
  const ResetScreens({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = ForgotPasswordController.instance;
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
                    Ctext.resetTitle,
                    style: Theme.of(
                      context,
                    ).textTheme.headlineLarge?.copyWith(color: Ccolors.primary),
                  ),
                  const SizedBox(height: Csizes.spaceBtwSections),
                  Text(
                    Ctext.resetSubtitle,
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
              // Form password
              // form reset password
              Form(
                key: controller.resetFormKey,
                child: Obx(()=>
                  TextFormField(
                    controller: controller.newPassword,
                    obscureText: controller.hiddePassword.value,
                    validator: (v) => (v?.length ?? 0) >= 6 ? null : 'at least 6 character',
                    decoration: InputDecoration(
                      labelText: Ctext.resetPassword1,
                      filled: true,
                      fillColor: dark ? Ccolors.black : Ccolors.accent,
                      suffixIcon: const Icon(Icons.remove_red_eye_outlined),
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
              ),
              const SizedBox(height: Csizes.spaceBtwItems),
              // form validate password
              TextFormField(
                controller: controller.confirmPassword,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: Ctext.resetPassword2,
                  filled: true,
                  fillColor: dark ? Ccolors.black : Ccolors.accent,
                  suffixIcon: const Icon(Icons.remove_red_eye_outlined),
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
              const SizedBox(height: Csizes.spaceBtwItems),
              // button submit
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: controller.resetPassword,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Ccolors.buttonPrimary,
                    padding: EdgeInsets.only(top: 18, bottom: 18),
                    side: BorderSide.none,
                    elevation: 8,
                    shadowColor: Ccolors.secondary.withOpacity(0.5),
                  ),
                  child: Center(
                    child: Text(
                      Ctext.resetButtonCaption,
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
