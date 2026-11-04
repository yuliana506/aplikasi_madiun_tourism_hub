// ignore_for_file: camel_case_types

import 'package:aplikasi_magang/common/widgets/layout/grid_layout.dart';
import 'package:aplikasi_magang/common/widgets/profileimagepict/profile_image_pict.dart';
import 'package:aplikasi_magang/data/models/events/event_models.dart';
import 'package:aplikasi_magang/features/authentication/controllers/event/event_controller.dart';
import 'package:aplikasi_magang/features/authentication/controllers/monuments/monuments_controller.dart';
import 'package:aplikasi_magang/features/authentication/controllers/profile/profile_controller.dart';
import 'package:aplikasi_magang/features/authentication/screens/account/edit%20profile/edit_profile_screens.dart';
import 'package:aplikasi_magang/features/authentication/screens/homescreens/widgets/ar_button.dart';
import 'package:aplikasi_magang/features/authentication/screens/homescreens/widgets/catalog_monument.dart';
import 'package:aplikasi_magang/features/authentication/screens/homescreens/widgets/catalog_slider.dart';
import 'package:aplikasi_magang/features/authentication/screens/homescreens/widgets/drawer_custom.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/constants/sizes.dart';
import 'package:aplikasi_magang/util/constants/text_string.dart';
import 'package:aplikasi_magang/util/helpers/helper.dart';
import 'package:aplikasi_magang/util/theme/custom_theme.dart/custom_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, });


  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProfileController>();
    final monumentController = Get.find<MonumentsController>();
    final eventController = Get.find<EventController>();
    final dark = ChelperDictionary.isDarkMode(context);
    // final loginController = Get.find<LogoutController>();

    // final selectedIndex = 0;
    return Scaffold(
      // appBar 1
      appBar: CappBar(
        title: Column(
          children: [
            // Text(
            //   Ctext.appBarTitle,
            //   style: Theme.of(context).textTheme.headlineMedium!.apply(
            //     color: dark ? Ccolors.white : Ccolors.darkGrey,
            //   ),
            // ),
            RichText(
              text: TextSpan(
                style: Theme.of(context).textTheme.headlineMedium!.apply(
                  color: dark ? Ccolors.white : Ccolors.darkGrey,
                ),
                children: [
                  const TextSpan(text: 'Halo, '),
                  TextSpan(
                    text: controller.firstName.value,
                    style: Theme.of(context).textTheme.headlineMedium!.apply(
                      color: dark ? Ccolors.white : Ccolors.darkGrey,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          CprofileImagePict(
            onPressed: () => Get.to(() => EditProfileScreens()),
          ),
        ],
      ),
      // Drawer
      drawer: CdrawerCustom(),
      backgroundColor: dark ? Ccolors.black : Ccolors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // // categories spot photo
            // Padding(
            //   padding: EdgeInsets.symmetric(horizontal: Csizes.defaultSpace),
            //   child: Column(
            //     children: [
            //       // categories scroll
            //       CcategoriesScroll(selectedIndex: selectedIndex),
            //     ],
            //   ),
            // ),
            // const SizedBox(height: Csizes.spaceBtwScreens),

            // caraousel banner
            const SizedBox(height: Csizes.spaceBtwItems),
            Obx(() {
              final events = eventController.events.toList();
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: Csizes.defaultSpace),
                child: CcatalogSlider(events: events, onEventTap: (event) {}),
              );
            }),
            const SizedBox(height: Csizes.spaceBtwItems),
            // AR button
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: Csizes.defaultSpace,
              ),
              child: Car_button(),
            ),
            // Header catalog recomendasi dan button view all
            Padding(
              padding: EdgeInsets.symmetric(horizontal: Csizes.defaultSpace),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    Ctext.titleCatalog,
                    style: Theme.of(context).textTheme.headlineSmall!.apply(
                      color: dark ? Colors.white : Ccolors.darkGrey,
                    ),
                    textAlign: TextAlign.start,
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      'View All',
                      style: Theme.of(
                        context,
                      ).textTheme.labelSmall!.apply(color: Ccolors.info),
                    ),
                  ),
                ],
              ),
            ),
            // container catalog spot foto
            // const SizedBox(height: Csizes.defaultSpace),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: Csizes.defaultSpace,
              ),
              child: Obx(() {
                return CgridLayout(
                  itemCount: monumentController.monuments.length,
                  itemBuilder: (_, index) {
                    final monument = monumentController.monuments[index];
                    return CcatalogMonument(
                      monumentController: monumentController,
                      monument: monument,
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
