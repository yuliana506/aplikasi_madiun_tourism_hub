import 'package:aplikasi_magang/features/authentication/screens/account/edit%20profile/widgets/button_edit_profile.dart';
import 'package:aplikasi_magang/features/authentication/screens/account/edit%20profile/widgets/container_edit_profile.dart';
import 'package:aplikasi_magang/features/authentication/screens/account/edit%20profile/widgets/profile_edit_picture.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/helpers/helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditProfileScreens extends StatelessWidget {
  const EditProfileScreens({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = ChelperDictionary.isDarkMode(context);
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: dark ? Colors.white : Ccolors.darkGrey,
          ),
        ),
        title: Text(
          'Edit profile',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            color: dark ? Colors.white : Ccolors.darkGrey,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 29),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // profile foto edit
            CprofilePictureEdit(),
        
            const SizedBox(height: 33),
            // container profile
            CcontainerEditProfile(),
            const Spacer(),
            // button Edit
            Padding(
              padding: const EdgeInsets.only(bottom: 40),
              child: CbuttonEditProfile(),
            ),
          ],
        ),
      ),
    );
  }
}
