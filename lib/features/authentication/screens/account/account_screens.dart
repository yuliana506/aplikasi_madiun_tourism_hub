import 'package:aplikasi_magang/common/widgets/containers/primary_header_container.dart';
import 'package:aplikasi_magang/common/widgets/icons/rounded_icons.dart';
import 'package:aplikasi_magang/features/authentication/controllers/logout/logout_controller.dart';
import 'package:aplikasi_magang/features/authentication/controllers/profile/profile_controller.dart';
import 'package:aplikasi_magang/features/authentication/screens/account/edit%20profile/edit_profile_screens.dart';
import 'package:aplikasi_magang/features/authentication/screens/account/widgets/listtile_account.dart';
import 'package:aplikasi_magang/features/authentication/screens/monument-journey/widget/journey_widget.dart';
import 'package:aplikasi_magang/util/constants/image_strings.dart';
import 'package:aplikasi_magang/util/constants/sizes.dart';
import 'package:aplikasi_magang/util/constants/text_string.dart';
import 'package:aplikasi_magang/util/helpers/helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AccountScreens extends StatelessWidget {
  const AccountScreens({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = ChelperDictionary.isDarkMode(context);
    final controller = Get.find<ProfileController>();
    return Scaffold(
      body: SingleChildScrollView(
        child: Stack(
          children: [
            Column(
              children: [
                CprimaryHeaderContainer(
                  child: Column(
                    children: [
                      // AppBar
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: AppBar(
                          title: Text(
                            Ctext.appBarAccount,
                            style: Theme.of(context).textTheme.headlineMedium!
                                .apply(color: Colors.white),
                          ),
                          centerTitle: false,
                          automaticallyImplyLeading: false,
                          actions: [Icon(Icons.more_vert, color: Colors.white)],
                        ),
                      ),
                      const SizedBox(height: 50),
                      // name user + email
                      Padding(
                        padding: const EdgeInsets.only(bottom: 14, left: 140),
                        child: Obx(
                          () => ListTile(
                            title: Text(
                              controller.fullName.value,
                              style: Theme.of(context).textTheme.headlineSmall!
                                  .apply(color: Colors.white),
                            ),
                            subtitle: Text(
                              controller.userEmail.value,
                              style: Theme.of(
                                context,
                              ).textTheme.bodySmall!.apply(color: Colors.white),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: Csizes.spaceBtwScreens),
                // // button Account
                // Padding(
                //   padding: const EdgeInsets.symmetric(horizontal: 25),
                //   child: Row(
                //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //     children: [
                //       CbuttonContainer(
                //         icon: Icons.castle,
                //         title: Ctext.titleButtonAccount,
                //         subtitle: Ctext.subtitleButtonAccount,
                //         onPressed: () {},
                //         colorIcon: Ccolors.info,
                //       ),
                //       CbuttonContainer(
                //         icon: Icons.place,
                //         title: Ctext.titleButtonAccount2,
                //         subtitle: Ctext.subtitleButtonAccount2,
                //         onPressed: () {},
                //         colorIcon: Colors.redAccent,
                //       ),
                //     ],
                //   ),
                // ),

                // Monument Journey Card
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  child: const MonumentJourneyCard(),
                
                ),
                const SizedBox(height: Csizes.spaceBtwItems),
                // ListTile Fiture
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25),

                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Column(
                        children: [
                          ClisttileAccount(
                            title: Ctext.titleList1,
                            icon: Icons.person_add_alt,
                            icontrail: Icons.arrow_forward_ios,
                            onTap: () {},
                          ),
                        ],
                      ),
                      const SizedBox(height: Csizes.spaceCategories),
                      ClisttileAccount(
                        title: Ctext.titleList2,
                        icon: Icons.logout,
                        icontrail: Icons.arrow_forward_ios,
                        onTap: () => LogoutController.instance.logout(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            // pofile picture
            Positioned(
              top: 140,
              left: 16,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  CircleAvatar(radius: 66, backgroundColor: dark? Colors.black : Colors.white),
                  GestureDetector(
                    onTap: () => Get.to(() => EditProfileScreens()),
                    child: Obx(
                      () => CircleAvatar(
                        radius: 60,
                        backgroundImage: controller.photoUrl.value != null
                            ? NetworkImage(controller.photoUrl.value!)
                            : AssetImage(Cimage.profileAppBar) as ImageProvider,
                        onBackgroundImageError:
                            controller.photoUrl.value != null
                            ? (exception, stackTrace) {
                                debugPrint(
                                  'Gagal memuat foto profile : $exception',
                                );
                              }
                            : null,
                      ),
                    ),
                  ),
                  // icon edit
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: CcircularIcons(
                      icon: Icons.border_color,
                      height: 37,
                      width: 37,
                      onPressed: () => Get.to(() => EditProfileScreens()),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
