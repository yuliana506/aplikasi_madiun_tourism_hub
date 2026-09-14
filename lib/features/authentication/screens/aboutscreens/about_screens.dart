import 'package:aplikasi_magang/common/widgets/curvewidgets/curve_widget.dart';
import 'package:aplikasi_magang/data/models/monument/monument_model.dart';
import 'package:aplikasi_magang/features/authentication/screens/aboutscreens/widgets/back_button_about.dart';
import 'package:aplikasi_magang/features/authentication/screens/aboutscreens/widgets/bottom_about_container.dart';
import 'package:aplikasi_magang/features/authentication/screens/aboutscreens/widgets/button_place.dart';
import 'package:aplikasi_magang/features/authentication/screens/aboutscreens/widgets/description_about.dart';
import 'package:aplikasi_magang/features/authentication/screens/aboutscreens/widgets/jarak_tempat.dart';
import 'package:aplikasi_magang/features/authentication/screens/aboutscreens/widgets/komentar_preview_section.dart';
import 'package:aplikasi_magang/features/authentication/screens/aboutscreens/widgets/location_place.dart';
import 'package:aplikasi_magang/features/authentication/screens/aboutscreens/widgets/star_location.dart';
import 'package:aplikasi_magang/features/authentication/screens/aboutscreens/widgets/title_place.dart';
import 'package:aplikasi_magang/features/authentication/screens/trackingscreens/tracking_screens.dart';
import 'package:aplikasi_magang/util/constants/image_strings.dart';
import 'package:aplikasi_magang/util/constants/sizes.dart';
import 'package:aplikasi_magang/util/constants/text_string.dart';
import 'package:aplikasi_magang/util/helpers/helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class AboutScreens extends StatelessWidget {
  const AboutScreens({super.key, required this.monuments});

  final MonumentModel monuments;

  @override
  Widget build(BuildContext context) {
    final dark = ChelperDictionary.isDarkMode(context);
    final imageUrl = monuments.imageUrl ?? '';

    return Scaffold(
      body: SingleChildScrollView(
        child: Stack(
          children: [
            Column(
              children: [
                Stack(
                  children: [
                    ClipPath(
                      clipper: CcustomCurveEdges(),
                      child: SizedBox(
                        height: 400,
                        width: MediaQuery.of(context).size.width,
                        child: imageUrl.isNotEmpty
                            ? Image.network(
                                imageUrl,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    Image.asset(
                                      Cimage.catalogSpotFoto1,
                                      fit: BoxFit.cover,
                                    ),
                              )
                            : Image.asset(
                                Cimage.catalogSpotFoto1,
                                fit: BoxFit.cover,
                              ),
                      ),
                    ),
                    Positioned(
                      top: 27,
                      left: 15,
                      child: BackButtonAbout(dark: dark),
                    ),
                  ],
                ),
                const SizedBox(height: Csizes.spaceBtwScreens),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CtitlePlace(title: monuments.name),
                                  const SizedBox(height: 2),
                                  ClocationPlace(
                                    location:
                                        monuments.originRegion ?? 'Madiun',
                                    icon: Icons.place_outlined,
                                  ),
                                  const SizedBox(height: 11),
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 13),
                                    child: CStarPlace(
                                      rating: monuments.averageRating ?? 0,
                                      totalLikes: monuments.totalLikes ?? 0,
                                    ),
                                  ),
                                  CjarakPlace(
                                    icon: Icons.place,
                                    jarak: Ctext.jarakPlace,
                                  ),
                                  const SizedBox(
                                    height: Csizes.spaceBtwScreens,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: Csizes.spacerow),
                            CbuttonPlace(
                              buttonCaption: '+',
                              onPressed: () => Get.to(
                                () => TrackingScreens(monument: monuments),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: Csizes.borderRadiusXl),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Cdescripstionabout(
                    dark: dark,
                    descriptionabout:
                        monuments.historyDescription ??
                        'Tidak ada deskripsi tersedia.',
                  ),
                ),
                const SizedBox(height: Csizes.spaceBtwScreens),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: KomentarPreviewSection(monumentId: monuments.id),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: bottom_about_bar(monuments: monuments),
    );
  }
}
