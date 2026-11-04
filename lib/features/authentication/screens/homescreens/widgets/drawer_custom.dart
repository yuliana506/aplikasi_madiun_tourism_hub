import 'package:aplikasi_magang/data/models/events/event_models.dart';
import 'package:aplikasi_magang/features/authentication/controllers/logout/logout_controller.dart';
import 'package:aplikasi_magang/features/authentication/controllers/profile/profile_controller.dart';
import 'package:aplikasi_magang/features/authentication/screens/account/edit%20profile/edit_profile_screens.dart';
import 'package:aplikasi_magang/features/authentication/screens/eventscreens/event_screens.dart';
import 'package:aplikasi_magang/features/authentication/screens/minimapscreens/minimaps_screens.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/constants/image_strings.dart';
import 'package:aplikasi_magang/util/constants/text_string.dart';
import 'package:aplikasi_magang/util/helpers/helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class CdrawerCustom extends StatelessWidget {
  const CdrawerCustom({super.key, });


  

  @override
  Widget build(BuildContext context) {
    final dark = ChelperDictionary.isDarkMode(context);
    final controller = Get.find<ProfileController>();
    return Drawer(
      elevation: 5,
      child: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(color: dark ? Colors.black : Colors.white),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  Stack(
                    children: [
                      Container(
                        height: 215,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Ccolors.secondary,
                          image: DecorationImage(
                            image: AssetImage(Cimage.imageBackgroundsideBar),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),

                      UserAccountsDrawerHeader(
                        decoration: BoxDecoration(color: Colors.transparent),
                        currentAccountPicture: Center(
                          child: GestureDetector(
                            onDoubleTap: () =>
                                Get.to(() => EditProfileScreens()),
                            child: Stack(
                              children: [
                                Center(
                                  child: CircleAvatar(
                                    backgroundColor: Ccolors.primary,
                                    radius: 50,
                                  ),
                                ),
                                Center(
                                  child: CircleAvatar(
                                    backgroundImage:
                                        controller.photoUrl.value != null
                                        ? NetworkImage(
                                            controller.photoUrl.value!,
                                          )
                                        : AssetImage(Cimage.profileAppBar)
                                              as ImageProvider,
                                    onBackgroundImageError:
                                        controller.photoUrl.value != null
                                        ? (exception, stackTrace) {
                                            debugPrint(
                                              'Gagal memuat foto profile : $exception',
                                            );
                                          }
                                        : null,
                                    radius: 32,
                                  ),
                                ),
                                Positioned(
                                  left: 5,
                                  bottom: 0,
                                  child: Container(
                                    height: 15,
                                    width: 15,
                                    decoration: BoxDecoration(
                                      color: Ccolors.warning,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        accountName: Text(
                          controller.fullName.value,
                          style: Theme.of(context).textTheme.titleLarge!.apply(
                            color: Ccolors.accent,
                            fontWeightDelta: 2,
                          ),
                        ),
                        accountEmail: Text(
                          controller.userEmail.value,
                          style: Theme.of(
                            context,
                          ).textTheme.titleMedium!.apply(color: Ccolors.accent),
                        ),
                        arrowColor: Ccolors.bordersecondary,
                      ),
                    ],
                  ),
                  ListTile(
                    leading: Icon(
                      Icons.event_available_outlined,
                      color: dark ? Ccolors.accent : Ccolors.primary,
                    ),
                    title: Text(
                      Ctext.listDrawer1,
                      style: Theme.of(context).textTheme.titleMedium!.apply(
                        color: dark ? Ccolors.accent : Ccolors.primary,
                      ),
                    ),
                    onTap: () => Get.to(() => EventScreens()),
                  ),
                  ListTile(
                    leading: Icon(
                      Icons.map_outlined,
                      color: dark ? Ccolors.accent : Ccolors.primary,
                    ),
                    title: Text(
                      Ctext.listDrawer2,
                      style: Theme.of(context).textTheme.titleMedium!.apply(
                        color: dark ? Ccolors.accent : Ccolors.primary,
                      ),
                    ),
                    onTap: () => Get.to(() => MinimapsScreens()),
                  ),
                  ListTile(
                    leading: Icon(
                      Icons.camera_outlined,
                      color: dark ? Ccolors.accent : Ccolors.primary,
                    ),
                    title: Text(
                      Ctext.listDrawer3,
                      style: Theme.of(context).textTheme.titleMedium!.apply(
                        color: dark ? Ccolors.accent : Ccolors.primary,
                      ),
                    ),
                    onTap: () {},
                  ),
                ],
              ),
            ),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: ListTile(
                  leading: Icon(
                    Icons.logout,
                    color: dark ? Ccolors.accent : Ccolors.primary,
                  ),
                  title: Text(
                    Ctext.listDrawer4,
                    style: Theme.of(context).textTheme.titleMedium!.apply(
                      color: dark ? Ccolors.accent : Ccolors.primary,
                    ),
                  ),
                  onTap: () => LogoutController.instance.logout(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
