import 'package:aplikasi_magang/features/authentication/controllers/profile/profile_controller.dart';
import 'package:aplikasi_magang/features/authentication/screens/account/edit%20profile/widgets/profile_list_main.dart';
import 'package:aplikasi_magang/features/authentication/screens/account/edit%20profile/widgets/profile_title_edit.dart';
import 'package:aplikasi_magang/features/authentication/screens/account/main%20profile/main_profile_screens.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/constants/text_string.dart';
import 'package:aplikasi_magang/util/helpers/helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/state_manager.dart';

class CcontainerEditProfile extends StatelessWidget {
  const CcontainerEditProfile({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = ChelperDictionary.isDarkMode(context);
    final controller = Get.find<ProfileController>();
    return Container(
      decoration: BoxDecoration(
        color: dark ? Ccolors.darkGrey : Ccolors.accent,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        child: Column(
          mainAxisSize: MainAxisSize.min,

          children: [
            CprofileTitleEdit(
              title: Ctext.titlemainProfile,
              icon: Icons.border_color,
              onPressed: () => Get.to(() => const MainProfileScreens()),
            ),

            // main user list
            // CMainUserWidget(
            //   icon: Icons.account_circle,
            //   value: 'anna506',
            //   title: Ctext.profilemainUsername,
            // ),
            const SizedBox(height: 17),
            Obx(
            ()=> Column(
                children: [
                  CMainUserWidget(
                    icon: Icons.badge_outlined,
                    value:
                        controller.fullName.value,
                    title: Ctext.profilemainname,
                  ),
              
                  const SizedBox(height: 17),
                  CMainUserWidget(
                    icon: Icons.mail_outline,
                    value: controller.userEmail.value,
                    title: Ctext.profilemainEmail,
                  ),
                  const SizedBox(height: 17),
                  CMainUserWidget(
                    icon: Icons.phone,
                    value: controller.userPhone.value,
                    title: Ctext.profilemainPhoneNumber,
                  ),
                  const SizedBox(height: 17),
                  Divider(
                    indent: 0,
                    endIndent: 10,
                    thickness: 3,
                    color: dark
                        ? Colors.white.withOpacity(0.2)
                        : Ccolors.primary.withOpacity(0.2),
                  ),
                ],
              ),
            ),
            // general title
            CprofileTitleEdit(
              title: Ctext.titlegeneralLocation,
              icon: Icons.border_color,
              onPressed: () => Get.to(() => const MainProfileScreens()),
            ),
            // CMainUserWidget(
            //   icon: Icons.location_on_outlined,
            //   value: 'accept',
            //   title: Ctext.profilegeneralLocation,
            // ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
