import 'package:aplikasi_magang/common/styles/spacing_styles_sc.dart';
import 'package:aplikasi_magang/features/authentication/controllers/forgot_password/forgot_password_controller.dart';
import 'package:aplikasi_magang/features/authentication/screens/login/login_screens.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/constants/sizes.dart';
import 'package:aplikasi_magang/util/constants/text_string.dart';
import 'package:aplikasi_magang/util/helpers/helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class OtpScreens extends StatelessWidget {
  const OtpScreens({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = ChelperDictionary.isDarkMode(context);
    final controller = ForgotPasswordController.instance;
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: SpacingStylesSc.spacingScreenVIew2,
          child: Column(
            children: [
              Column(
                children: [
                  Align(
                    alignment: AlignmentGeometry.topLeft,
                    child: IconButton(
                      onPressed: () => Get.to(() => LoginScreens()),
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
                    Ctext.otpTitle,
                    style: Theme.of(
                      context,
                    ).textTheme.headlineLarge?.copyWith(color: Ccolors.primary),
                  ),
                  const SizedBox(height: Csizes.spaceBtwSections),
                  Text(
                    Ctext.otpSubtitle,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: dark ? Ccolors.accent : Ccolors.darkGrey,
                      fontSize: 14,
                    ),
                    maxLines: 2,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
              // otp form
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(6, (i) {
                  return SizedBox(
                    height: 70,
                    width: 48,
                    child: TextFormField(
                      controller: controller.otpControllers[i],
                      focusNode: controller.otpFocusNodes[i],
                      autofocus: i == 0,
                      onChanged: (value) => controller.onOtpChanged(i, value),
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleLarge,
                      inputFormatters: [
                        LengthLimitingTextInputFormatter(1),
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                      decoration: InputDecoration(
                        counterText: '',
                        filled: true,
                        fillColor: dark ? Ccolors.black : Ccolors.accent,
                        border: const OutlineInputBorder(
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(
                            color: Ccolors.primary,
                            width: 2.0,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  );
                }),
              ),

              const SizedBox(height: Csizes.spaceBtwItems),
              // button submit
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: controller.verifyOtp,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Ccolors.buttonPrimary,
                    padding: EdgeInsets.only(top: 18, bottom: 18),
                    side: BorderSide.none,
                    elevation: 8,
                    shadowColor: Ccolors.secondary.withOpacity(0.5),
                  ),
                  child: Center(
                    child: Text(
                      Ctext.otpButtonCaption,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Ccolors.accent,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: Csizes.spaceBtwItems),
              // button caption
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    Ctext.otpCaption1,
                    style: Theme.of(
                      context,
                    ).textTheme.titleSmall?.copyWith(fontSize: 14),
                  ),
                  const SizedBox(width: 2),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      Ctext.otpCaption2,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontSize: 14,
                        color: Ccolors.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
