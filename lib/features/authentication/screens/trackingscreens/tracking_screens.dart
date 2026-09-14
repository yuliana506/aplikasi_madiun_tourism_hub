import 'dart:ui';

import 'package:aplikasi_magang/data/models/monument/monument_model.dart';
import 'package:aplikasi_magang/features/authentication/controllers/tracking/tracking_controller.dart';
import 'package:aplikasi_magang/features/authentication/screens/trackingscreens/widgets/circle_icon_button.dart';
import 'package:aplikasi_magang/features/authentication/screens/trackingscreens/widgets/intruction_banner.dart';
import 'package:aplikasi_magang/features/authentication/screens/trackingscreens/widgets/remaining_container.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/helpers/helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/route_manager.dart';
import 'package:get/state_manager.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class TrackingScreens extends StatelessWidget {
  const TrackingScreens({super.key, required this.monument});

  final MonumentModel monument;

  @override
  Widget build(BuildContext context) {
    final dark = ChelperDictionary.isDarkMode(context);
    if (monument.latitude == null || monument.longitude == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Rute ke monumen')),
        body: const Center(child: Text('Lokasi monumen belum tersedia ')),
      );
    }
    final controller = Get.put(TrackingController(monument));

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Route ke ${monument.name}',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            color: dark ? Ccolors.accent : Ccolors.darkerGrey,
          ),
        ),
        backgroundColor: Ccolors.primary.withOpacity(0.9),
        leading: CcircleIconButton(
          icon: Icons.arrow_back_ios_new,
          onTap: () => Get.back(),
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
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.errorMessage.value.isNotEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                controller.errorMessage.value,
                textAlign: TextAlign.center,
              ),
            ),
          );
        }
        final start =
            controller.currentPosition.value ??
            LatLng(monument.latitude!, monument.longitude!);

        return Stack(
          children: [
            GoogleMap(
              initialCameraPosition: CameraPosition(target: start, zoom: 16),
              onMapCreated: controller.onMapCreated,
              myLocationEnabled: true,
              myLocationButtonEnabled: false,
              zoomControlsEnabled: false,
              markers: controller.markers.toSet(),
              polylines: controller.polylines.toSet(),
            ),

            // tombol back
            Positioned(
              top: 16,
              left: 16,
              right: 16,
              child: Obx(() {
                if (controller.currentIntruction.value.isEmpty) {
                  return const SizedBox.shrink();
                }
                return InstructionBanner(
                  instruction: controller.currentIntruction.value,
                  maneuver: controller.currentManeuver.value,
                );
              }),
            ),
            Positioned(
              left: 16,
              right: 16,
              bottom: 24,
              child: Obx(
                () => RemainingInfoCard(
                  distanceText: controller.distanceText.value,
                  durationText: controller.durationText.value,
                ),
              ),
            ),
          ],
        );
      }),
      // floatingActionButton: FloatingActionButton(onPressed:
      // () => controller.debugSimulateReachNextStep(),
      // child: const Icon(Icons.skip_next),
      // ),
    );
  }
}
