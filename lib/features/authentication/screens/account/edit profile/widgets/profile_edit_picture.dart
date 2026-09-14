import 'package:aplikasi_magang/common/widgets/icons/rounded_icons.dart';
import 'package:aplikasi_magang/features/authentication/controllers/profile/profile_controller.dart';
import 'package:aplikasi_magang/features/authentication/screens/account/main%20profile/main_profile_screens.dart';
import 'package:aplikasi_magang/features/authentication/screens/image%20picker/image_picker_screens.dart';
import 'package:aplikasi_magang/util/constants/image_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/state_manager.dart';

class CprofilePictureEdit extends StatelessWidget {
  const CprofilePictureEdit({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProfileController>();
    return Stack(
      children: [
        CircleAvatar(
          radius: 60,
          backgroundImage: controller.photoUrl.value != null
              ? NetworkImage(controller.photoUrl.value!)
              : AssetImage(Cimage.profileAppBar) as ImageProvider,
          onBackgroundImageError: controller.photoUrl.value != null
              ? (exception, stackTrace) {
                  debugPrint('Gagal memuat foto profile : $exception');
                }
              : null,
        ),
        

        //icons pencil
        Positioned(
          right: 0,
          bottom: 0,
          child: CcircularIcons(
            icon: Icons.border_color,
            height: 37,
            width: 37,
            onPressed: () => Get.to(() => const MainProfileScreens()),
          ),
        ),
      ],
    );
  }
}
