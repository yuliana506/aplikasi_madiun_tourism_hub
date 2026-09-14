import 'package:aplikasi_magang/common/widgets/loader/loaders.dart';
import 'package:aplikasi_magang/data/models/monument/monument_model.dart';
import 'package:aplikasi_magang/features/authentication/controllers/monuments/monuments_controller.dart';
import 'package:aplikasi_magang/util/markers/marker_icon_generate.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MinimapsController extends GetxController {
  final MonumentsController _monumentsController =
      Get.find<MonumentsController>();

  GoogleMapController? mapController;
  final RxSet<Marker> markers = <Marker>{}.obs;
  final RxBool isLoading = true.obs;
  final Rx<LatLng?> currentPositionn = Rx<LatLng?>(null);

  final Rxn<MonumentModel> selectedMonument = Rxn<MonumentModel>();
  final RxString searchQuery = ''.obs;

  static const LatLng _madiunCenter = LatLng(-7.624040, 111.520325);

  List<MonumentModel> get searchResults {
    if (searchQuery.value.isEmpty) return [];
    final query = searchQuery.value.toLowerCase();
    return _monumentsController.monuments
        .where((m) => m.name.toLowerCase().contains(query))
        .toList();
  }

  @override
  void onInit() {
    super.onInit();
    _initMap();
  }

  Future<void> _initMap() async {
    try {
      final hasPremission = await _ensureLocationPermission();
      if (hasPremission) {
        final position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high,
        );
        currentPositionn.value = LatLng(position.latitude, position.longitude);
      }
      await _buildMarkers();
    } catch (e) {
      CLoaders.erorrSnackBar(title: 'oh snap!', message: 'terjadi error $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _buildMarkers() async {
    final newMarkers = <Marker>{};
    const batchSize = 3;
    final monumentsWithLocation = _monumentsController.monuments
        .where((m) => m.latitude != null && m.longitude != null)
        .toList();

    for (var i = 0; i < monumentsWithLocation.length; i += batchSize) {
      final batch = monumentsWithLocation.skip(i).take(batchSize);

      final results = await Future.wait(
        batch.map((monument) async {
          final icon = await MarkerIconGenerate.generateCircleMarker(
            cacheKey: monument.id.toString(),
            imageUrl: monument.imageUrl,
          );
          return Marker(
            markerId: MarkerId('monument_${monument.id}'),
            position: LatLng(monument.latitude!, monument.longitude!),
            icon: icon,
            anchor: const Offset(0.5, 0.5),
            onTap: () => selectMonument(monument),
          );
        }),
      );

      newMarkers.addAll(results);
      markers.assignAll(
        newMarkers,
      ); // update bertahap, biar UI juga tidak nge-freeze nunggu semua selesai
    }
  }

  void selectMonument(MonumentModel monument) {
    selectedMonument.value = monument;
    if (monument.latitude != null && monument.longitude != null) {
      mapController?.animateCamera(
        CameraUpdate.newLatLngZoom(
          LatLng(monument.latitude!, monument.longitude!),
          17,
        ),
      );
    }
  }

  void clearSelection() => selectedMonument.value = null;
  void onSearchChanged(String query) => searchQuery.value = query;

  void selectFromSearch(MonumentModel monument) {
    searchQuery.value = '';
    selectMonument(monument);
  }

  String distanceToMonument(MonumentModel monument) {
    if (currentPositionn.value == null ||
        monument.latitude == null ||
        monument.longitude == null) {
      return '-';
    }

    final meters = Geolocator.distanceBetween(
      currentPositionn.value!.latitude,
      currentPositionn.value!.longitude,
      monument.latitude!,
      monument.longitude!,
    );

    if (meters < 1000) return '${meters.round()} m';
    return '${(meters / 1000).toStringAsFixed(1)} km';
  }

  Future<bool> _ensureLocationPermission() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return false;

    var permisson = await Geolocator.checkPermission();
    if (permisson == LocationPermission.denied) {
      permisson = await Geolocator.requestPermission();
      if (permisson == LocationPermission.denied) return false;
    }

    return permisson != LocationPermission.deniedForever;
  }

  void onMapCreated(GoogleMapController controller) {
    mapController = controller;
    final target = currentPositionn.value ?? _madiunCenter;
    mapController!.animateCamera(CameraUpdate.newLatLngZoom(target, 14));
  }

  Future<void> goToUserLocation() async {
    try {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      await mapController?.animateCamera(
        CameraUpdate.newLatLngZoom(
          LatLng(position.latitude, position.longitude),
          16.0,
        ),
      );
    } catch (e) {
      CLoaders.erorrSnackBar(
        title: 'gagal',
        message: 'tidak dapat mengambil loksi terkini: $e',
      );
    }
  }

  @override
  void onClose() {
    mapController?.dispose();
    super.onClose();
  }
}
