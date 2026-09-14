import 'package:aplikasi_magang/features/authentication/controllers/login/login_controller.dart';
import 'package:aplikasi_magang/features/authentication/screens/forgetpassword/forget_screens.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/constants/sizes.dart';
import 'package:aplikasi_magang/util/constants/text_string.dart';
import 'package:aplikasi_magang/util/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class CloginForm extends StatelessWidget {
 
  CloginForm({super.key, required this.dark});
  

  final bool dark;
  @override
  Widget build(BuildContext context) {
    final controller = Get.find<LoginController>();
    return Form(
      key: controller.loginFormKey,
      child: Column(
        children: [
          TextFormField(
            controller: controller.email,
            obscureText: false,
            validator: (value) => Cvalidator.validateEmail(value),
            decoration: InputDecoration(
              labelText: Ctext.loginForm1,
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
          const SizedBox(height: Csizes.spaceBtwItems),
          Obx(
            () => TextFormField(
              controller: controller.password,
              validator: (value) => Cvalidator.validatePassword(value),
              obscureText: controller.hidePassword.value,
              decoration: InputDecoration(
                labelText: Ctext.loginForm2,
                filled: true,
                fillColor: dark ? Ccolors.black : Ccolors.accent,
                suffixIcon: IconButton(
                  onPressed: () => controller.hidePassword.value =
                      !controller.hidePassword.value,
                  icon: Icon(
                    controller.hidePassword.value
                        ? Icons.visibility_off
                        : Icons.visibility,
                  ),
                ),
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
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // remember Me
              Row(
                children: [
                  Obx(
                    () => Checkbox(
                      value: controller.rememberMe.value,
                      onChanged: (value) => controller.rememberMe.value =
                          !controller.rememberMe.value,
                    ),
                  ),
                  const Text(Ctext.loginRemember),
                ],
              ),
              // Forget Password
              TextButton(
                onPressed: () => Get.to(() => const ForgetScreens()),
                child: Text(
                  Ctext.loginForgot,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontSize: 14,
                    color: Ccolors.info,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
