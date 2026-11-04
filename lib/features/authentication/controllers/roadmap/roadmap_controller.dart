import 'package:aplikasi_magang/common/widgets/loader/loaders.dart';
import 'package:aplikasi_magang/data/models/roadmapmodel/roadmap_item.dart';
import 'package:aplikasi_magang/data/repositories/monument/monument_repository.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/state_manager.dart';

class RoadmapController extends GetxController {
  static RoadmapController get instance => Get.find();
  final MonumentRepository _repo = MonumentRepository();

  final RxBool isLoading = true.obs;
  final RxList<RoadmapItem> items = <RoadmapItem>[].obs;
  final RxString errorMessage =''.obs;

  int get visitedCount => items.where((i) => i.status == RoadmapStatus.completed).length;
  int get totalCount =>items.length;
  

  @override
  void onInit() {
    super.onInit();
    loadRoadmap();
  }


Future<void> loadRoadmap() async {
  try {
    isLoading.value = true;
    errorMessage.value = '';

    double? lat;
    double? lng;
    final hasPermission = await _ensureLocationPermission();
    if (hasPermission) {
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      lat = position.latitude;
      lng = position.longitude;
    }
    debugPrint('[ROADMAP] permission=$hasPermission lat=$lat lng=$lng');

    final json = await _repo.fecthJourney(latitude: lat, longitude: lng);
    debugPrint('[ROADMAP] response=$json');

    if (json['success'] != true) {
      throw Exception(json['message'] ?? 'Gagal memuat data journey');
    }

    final List<dynamic> data = json['data'];

    items.assignAll(
      data
      .whereType<Map<String, dynamic>>()
      .map(RoadmapItem.fromJson)
      .toList());
    debugPrint('[ROADMAP] items=${items.length}');
  } catch (e, stack) {
    debugPrint('[ROADMAP] error: $e\n$stack');
    errorMessage.value = e.toString().replaceFirst('Exception: ', '');
    CLoaders.erorrSnackBar(title: 'Oh Snap', message: errorMessage.value);
  } finally {
    isLoading.value = false;
  }
}

  Future<bool> _ensureLocationPermission() async {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) return false;
      
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) return false;
      }

      return permission != LocationPermission.deniedForever;
  }
  
}