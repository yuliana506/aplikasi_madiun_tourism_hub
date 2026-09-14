import 'package:aplikasi_magang/features/authentication/screens/account/main%20profile/main_profile_screens.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/constants/text_string.dart';
import 'package:aplikasi_magang/util/helpers/helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CbuttonEditProfile extends StatelessWidget {
  const CbuttonEditProfile({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = ChelperDictionary.isDarkMode(context);
    // final controller = Get.find<ProfileController>();
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: ()=> Get.to(()=> MainProfileScreens()),
        style: OutlinedButton.styleFrom(
          side: BorderSide(
            color: dark ? Colors.white : Ccolors.buttonPrimary,
            width: 3,
          ),
        ),
        child: Text(
          Ctext.profileeditButton,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            color: dark ? Colors.white : Ccolors.primary,
          ),
        ),
      ),
    );
  }
}
