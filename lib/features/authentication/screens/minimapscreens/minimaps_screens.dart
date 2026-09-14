import 'dart:ui';

import 'package:aplikasi_magang/features/authentication/controllers/minimaps/minimaps_controller.dart';
import 'package:aplikasi_magang/features/authentication/screens/aboutscreens/about_screens.dart';
import 'package:aplikasi_magang/features/authentication/screens/minimapscreens/widgets/image_dummy.dart';
import 'package:aplikasi_magang/features/authentication/screens/minimapscreens/widgets/mini_circle_button.dart';
import 'package:aplikasi_magang/features/authentication/screens/minimapscreens/widgets/monument_preview_card.dart';
import 'package:aplikasi_magang/features/authentication/screens/minimapscreens/widgets/search_bar_screens.dart';
import 'package:aplikasi_magang/features/authentication/screens/minimapscreens/widgets/search_result_screens.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/helpers/helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MinimapsScreens extends StatelessWidget {
  const MinimapsScreens({super.key});

  @override
  Widget build(BuildContext context) {
    final minicontroller = Get.find<MinimapsController>();
    final dark = ChelperDictionary.isDarkMode(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Ccolors.primary.withOpacity(0.9),
        title: Text(
          'Minimaps',
          style: Theme.of(context).textTheme.headlineMedium!.copyWith(
            color: dark ? Ccolors.white : Ccolors.darkGrey,
          ),
        ),
        elevation: 0,
        flexibleSpace: ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
            child: Container(color: Colors.transparent),
          ),
        ),
      ),
      body: Obx(() {
        if (minicontroller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: Ccolors.primary),
          );
        }

        return Stack(
          children: [
            GoogleMap(
              initialCameraPosition: const CameraPosition(
                target: LatLng(-7.624037, 111.520299),
                zoom: 14,
              ),
              onMapCreated: minicontroller.onMapCreated,
              myLocationEnabled: true,
              myLocationButtonEnabled: false,
              zoomControlsEnabled: false,
              markers: minicontroller.markers.toSet(),
              onTap: (_) => minicontroller.clearSelection(),
            ),
            Positioned(
              top: 16,
              left: 16,
              right: 16,
              child: Column(
                children: [
                  MiniSearchBar(controller: minicontroller),
                  Obx(() {
                    final results = minicontroller.searchResults;
                    if (results.isEmpty) return const SizedBox.shrink();
                    return SearchResultScreens(
                      controller: minicontroller,
                      results: results,
                    );
                  }),
                ],
              ),
            ),
            // tombol zoom
            Positioned(
              right: 16,
              bottom: 24,
              child: Obx(() {
                if (minicontroller.selectedMonument.value != null) {
                  return const SizedBox.shrink();
                }
                return Column(
                  children: [
                    MiniCircleButton(
                      icon: Icons.add,
                      onTap: () => minicontroller.mapController?.animateCamera(
                        CameraUpdate.zoomIn(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    MiniCircleButton(
                      icon: Icons.remove,
                      onTap: () => minicontroller.mapController?.animateCamera(
                        CameraUpdate.zoomOut(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    MiniCircleButton(
                      icon: Icons.my_location_outlined,
                      onTap: () => minicontroller.goToUserLocation(),
                    ),
                  ],
                );
              }),
            ),
            Positioned(
              left: 16,
              right: 16,
              bottom: 24,
              child: Obx(
                () {
                  final monument = minicontroller.selectedMonument.value;

                  if (monument == null) return const SizedBox.shrink();
                  return ImageDummy(
                    distanceText: minicontroller.distanceToMonument(monument),
                    onTrack: () =>
                        Get.to(() => AboutScreens(monuments: monument)),
                    monument: monument,
                  );
                },
                // MonumentPreviewCard(distanceText: minicontroller.currentPositionn.toString(), onTrack: (){}
              ),
            ),
          ],
        );
      }),
    );
  }
}
