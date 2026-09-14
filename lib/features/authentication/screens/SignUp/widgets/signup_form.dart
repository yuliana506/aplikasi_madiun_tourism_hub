import 'package:aplikasi_magang/features/authentication/controllers/signup/signup_controller.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/constants/sizes.dart';
import 'package:aplikasi_magang/util/constants/text_string.dart';
import 'package:aplikasi_magang/util/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';

class CsignupForm extends StatelessWidget {
 
   CsignupForm({super.key, required this.dark});

  final bool dark;
  

  @override
  Widget build(BuildContext context) {
    final controller= Get.find<SignupController>();
    return Form(
      key: controller.signupFormKey,
      child: Column(
        children: [
          Row(
            children: [
              // first name
              Expanded(
                child: TextFormField(
                  controller: controller.firstname,
                  validator: (value) =>Cvalidator.validateEmptyText('First name', value),
                  obscureText: false,
                  decoration: InputDecoration(
                    labelText: Ctext.firstSignUp,
                    
                    filled: true,
                    fillColor: dark ? Ccolors.black : Ccolors.accent,
                    border: const OutlineInputBorder(
                      borderSide: BorderSide.none,
                    ),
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
              const SizedBox(width: 16),
              // last name
              Expanded(
                child: TextFormField(
                  controller: controller.lastname,
                  validator: (value) =>Cvalidator.validateEmptyText('Last Name', value),
                  obscureText: false,
                  decoration: InputDecoration(
                    labelText: Ctext.lastSignUp,
                    filled: true,
                    fillColor: dark ? Ccolors.black : Ccolors.accent,
                    border: const OutlineInputBorder(
                      borderSide: BorderSide.none,
                    ),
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
            ],
          ),
          const SizedBox(height: Csizes.spaceBtwItems),
          TextFormField(
            controller: controller.username,
            validator: (value) =>Cvalidator.validateEmptyText('Username', value),
            obscureText: false,
            decoration: InputDecoration(
              labelText: Ctext.signUpForm1,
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
          TextFormField(
            controller: controller.email,
            validator: (value) =>Cvalidator.validateEmail(value),
            obscureText: false,
            decoration: InputDecoration(
              labelText: Ctext.signUpForm2,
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
          TextFormField(
            controller: controller.phoneNumber,
            validator: (value) =>Cvalidator.validatePhoneNumber(value),
            obscureText: false,
            decoration: InputDecoration(
              labelText: Ctext.signUpForm3,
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
          Obx( () =>
            TextFormField(
              controller: controller.password,
              validator: (value) =>Cvalidator.validatePassword(value),
              obscureText: controller.hiddePassword.value,
              decoration: InputDecoration(
                labelText: Ctext.signUpForm4,
                filled: true,
                fillColor: dark ? Ccolors.black : Ccolors.accent,
                suffixIcon: IconButton(onPressed:()=> controller.hiddePassword.value = 
                !controller.hiddePassword.value, icon: Icon(controller.hiddePassword.value ? Icons.visibility_off : Icons.visibility)),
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
                  Obx( () =>  Checkbox(value: controller.privacyPolicy.value, onChanged: (value) => controller.privacyPolicy.value = !controller.privacyPolicy.value)),
                  Text(
                    Ctext.captionprivasi,
                    style: Theme.of(
                      context,
                    ).textTheme.labelMedium?.copyWith(color: Ccolors.info),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
