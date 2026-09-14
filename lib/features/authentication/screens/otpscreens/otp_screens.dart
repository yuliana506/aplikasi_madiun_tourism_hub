import 'package:aplikasi_magang/common/styles/spacing_styles_sc.dart';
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
              const SizedBox(height: Csizes.defaultSpace),
              Form(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      height: 70,
                      width: 56,
                      child: TextFormField(
                        onSaved: (pin1) {},
                        onChanged: (value) {
                          if (value.length == 1) {
                            FocusScope.of(context).nextFocus();
                          }
                        },
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        inputFormatters: [
                          LengthLimitingTextInputFormatter(1),
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: InputDecoration(
                          hintText: "0",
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
                    SizedBox(
                      height: 70,
                      width: 56,
                      child: TextFormField(
                        onSaved: (pin2) {},
                        onChanged: (value) {
                          if (value.length == 1) {
                            FocusScope.of(context).nextFocus();
                          }
                        },
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        inputFormatters: [
                          LengthLimitingTextInputFormatter(1),
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: InputDecoration(
                          hintText: "0",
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
                    SizedBox(
                      height: 70,
                      width: 56,
                      child: TextFormField(
                        onSaved: (pin3) {},
                        onChanged: (value) {
                          if (value.length == 1) {
                            FocusScope.of(context).nextFocus();
                          }
                        },
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        inputFormatters: [
                          LengthLimitingTextInputFormatter(1),
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: InputDecoration(
                          hintText: "0",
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
                    SizedBox(
                      height: 70,
                      width: 56,
                      child: TextFormField(
                        onSaved: (pin4) {},
                        onChanged: (value) {
                          if (value.length == 1) {
                            FocusScope.of(context).nextFocus();
                          }
                        },
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        inputFormatters: [
                          LengthLimitingTextInputFormatter(1),
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: InputDecoration(
                          hintText: "0",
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
                    SizedBox(
                      height: 70,
                      width: 56,
                      child: TextFormField(
                        onSaved: (pin5) {},
                        onChanged: (value) {
                          if (value.length == 1) {
                            FocusScope.of(context).nextFocus();
                          }
                        },
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        inputFormatters: [
                          LengthLimitingTextInputFormatter(1),
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: InputDecoration(
                          hintText: "0",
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
              ),
              const SizedBox(height: Csizes.spaceBtwItems),
              // button submit
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Get.to(() => const OtpScreens()),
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
