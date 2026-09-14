import 'dart:async';
import 'dart:ui';
import 'package:aplikasi_magang/common/widgets/loader/loaders.dart';
import 'package:aplikasi_magang/data/models/monument/monument_model.dart';
import 'package:aplikasi_magang/data/repositories/direction/directions_repository.dart';
import 'package:aplikasi_magang/data/repositories/direction/route_step.dart';
import 'package:aplikasi_magang/features/authentication/screens/arrival/arrival_screens.dart';
import 'package:aplikasi_magang/util/constants/colors.dart';
import 'package:aplikasi_magang/util/markers/marker_icon_generate.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class TrackingController extends GetxController {
  TrackingController(this.monument);
  static const double _arrivalThreshold = 5;
  bool _hasArrived = false;
  late final LatLng _destination;

  final RxString currentManeuver = ''.obs;
  static const double _averageWalkingSpeedMps = 1.4;
  final MonumentModel monument;
  final DirectionsRepository _directionsRepo = DirectionsRepository();
  static const double _turnReachedThreshold = 15;
  GoogleMapController? mapController;
  StreamSubscription<Position>? _positionStream;

  final Rx<LatLng?> currentPosition = Rx<LatLng?>(null);
  final RxBool isLoading = true.obs;
  final RxString errorMessage = ''.obs;
  final RxSet<Marker> markers = <Marker>{}.obs;

  final RxSet<Polyline> polylines = <Polyline>{}.obs;
  final RxString distanceText = ''.obs;
  final RxString durationText = ''.obs;

  List<RouteStep> _steps = [];
  int _currentStepIndex = 0;
  final RxString currentIntruction = ''.obs;
  final RxDouble distanceToNextTurn = 0.0.obs;

  List<LatLng> _fullRoutePoints = [];
  int _lastMathedIndex = 0;

  @override
  void onInit() {
    super.onInit();
    _initLocationTracking();
  }

  Future<void> _initLocationTracking() async {
    try {
      final hasPermission = await _ensureLocationPermission();
      if (!hasPermission) {
        errorMessage.value = 'Izin lokasi diperlukan untuk menampilkan rute';
        CLoaders.erorrSnackBar(
          title: 'Izin lokasi ditolak',
          message: 'Aktifkan izin lokasi di pengaturan untuk melanjutkan',
        );
        isLoading.value = false;
        return;
      }

      final monumentIcon = await MarkerIconGenerate.generateCircleMarker(
        cacheKey: monument.id.toString(),
        imageUrl: monument.imageUrl,
      );
      final destination = LatLng(monument.latitude!, monument.longitude!);
      _destination = destination;
      markers.add(
        Marker(
          markerId: MarkerId('monument_${monument.id}'),
          position: destination,
          icon: monumentIcon,
          anchor: const Offset(0.5, 0.5),
          infoWindow: InfoWindow(title: monument.name),
        ),
      );

      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      currentPosition.value = LatLng(position.latitude, position.longitude);
      mapController?.animateCamera(
        CameraUpdate.newLatLng(currentPosition.value!),
      );

      // ambil rute setelah posisi user didapat
      await _fetchRoute(currentPosition.value!, destination);
      _positionStream = Geolocator.getPositionStream(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          distanceFilter: 1,
        ),
      ).listen(_onPositionChanged);

      isLoading.value = false;
    } catch (e) {
      errorMessage.value = 'Gagal mendapatkan lokasi: $e';
      isLoading.value = false;
    }
  }

  Future<void> _fetchRoute(LatLng origin, LatLng destination) async {
    try {
      final result = await _directionsRepo.getDirections(
        origin: origin,
        destination: destination,
      );

      if (result == null) return;

      _fullRoutePoints = result.polylinePoints;
      _lastMathedIndex = 0;

      polylines.assignAll({
        Polyline(
          polylineId: const PolylineId('route'),
          points: result.polylinePoints,
          color: Ccolors.primary,
          width: 7,
        ),
      });

      // distanceText.value = result.distanceText;
      // durationText.value = result.durationText;

      _steps = result.steps;
      _currentStepIndex = 0;
      if (_steps.isNotEmpty) {
        currentIntruction.value = _steps.first.instruction;
        currentManeuver.value = _steps.first.maneuver;
      }

      _updateRemainingInfo();
    } catch (e) {
      CLoaders.erorrSnackBar(title: 'info', message: 'gagal memuat rute: $e');
    }
  }

  void _onPositionChanged(Position pos) {
    final latLng = LatLng(pos.latitude, pos.longitude);
    currentPosition.value = latLng;
    _checkTurnProgress(latLng);
    _updatePolylineProgress(latLng);
    _updateRemainingInfo();
    _chekArrival(latLng);
  }

  void _checkTurnProgress(LatLng userLocation) {
    if (_steps.isEmpty || _currentStepIndex >= _steps.length) return;

    final currentStep = _steps[_currentStepIndex];
    final distance = Geolocator.distanceBetween(
      userLocation.latitude,
      userLocation.longitude,
      currentStep.endLocation.latitude,
      currentStep.endLocation.longitude,
    );
    distanceToNextTurn.value = distance;

    final isLastStep = _currentStepIndex == _steps.length - 1;
    if (distance <= _turnReachedThreshold && !isLastStep) {
      _currentStepIndex++;
      currentIntruction.value = _steps[_currentStepIndex].instruction;
      currentManeuver.value = _steps[_currentStepIndex].maneuver;

      Get.snackbar(
        'petunjuk arah',
        currentIntruction.value,
        duration: const Duration(seconds: 4),
      );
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

  void onMapCreated(GoogleMapController controller) {
    mapController = controller;
    // kalau posisi user sudah didapat duluan sebelum map siap, animasikan sekarang
    if (currentPosition.value != null) {
      mapController!.animateCamera(
        CameraUpdate.newLatLng(currentPosition.value!),
      );
    }
  }

  void debugSimulateReachNextStep() {
    if (_steps.isEmpty || _currentStepIndex >= _steps.length) return;
    final currentStep = _steps[_currentStepIndex];
    _onPositionChanged(
      Position(
        longitude: currentStep.endLocation.longitude,
        latitude: currentStep.endLocation.latitude,
        timestamp: DateTime.now(),
        accuracy: 1,
        altitude: 0,
        altitudeAccuracy: 1,
        heading: 0,
        headingAccuracy: 1,
        speed: 0,
        speedAccuracy: 1,
      ),
    );
  }

  void _updatePolylineProgress(LatLng userLocation) {
    if (_fullRoutePoints.isEmpty) return;

    int closestIndex = _lastMathedIndex;
    double closestDistane = double.infinity;

    for (int i = _lastMathedIndex; i < _fullRoutePoints.length; i++) {
      final distance = Geolocator.distanceBetween(
        userLocation.latitude,
        userLocation.longitude,
        _fullRoutePoints[i].latitude,
        _fullRoutePoints[i].longitude,
      );

      if (distance < closestDistane) {
        closestDistane = distance;
        closestIndex = i;
      }
    }

    _lastMathedIndex = closestIndex;

    final remainingPoints = [
      userLocation,
      ..._fullRoutePoints.sublist(closestIndex),
    ];

    polylines.assignAll({
      Polyline(
        polylineId: const PolylineId('route'),
        points: remainingPoints,
        color: Ccolors.primary,
        width: 7,
      ),
    });
  }

  double _calculateRemainingDistance() {
    if (_fullRoutePoints.isEmpty) return 0;

    double total = 0;
    for (int i = _lastMathedIndex; i < _fullRoutePoints.length - 1; i++) {
      total += Geolocator.distanceBetween(
        _fullRoutePoints[i].latitude,
        _fullRoutePoints[i].longitude,
        _fullRoutePoints[i + 1].latitude,
        _fullRoutePoints[i + 1].longitude,
      );
    }
    return total;
  }

  void _updateRemainingInfo() {
    final remainingMeters = _calculateRemainingDistance();
    distanceText.value = _formatDistance(remainingMeters);
    durationText.value = _estimateRemainigDuration(remainingMeters);
  }

  String _formatDistance(double meters) {
    if (meters < 1000) return '${meters.round()} m' ;
    return '${(meters/ 1000).toStringAsFixed(1)} km';
  }

  String _estimateRemainigDuration(double remainingMeters) {
    final seconds = remainingMeters / _averageWalkingSpeedMps;
    final minutes = (seconds / 60).round();
    if (minutes < 1) return '< 1 menit';
    if (minutes < 60) return '$minutes menit';
    final hours = minutes ~/60;
    return '$hours jam ${minutes % 60} menit';
  }

  void _chekArrival(LatLng userLocation){
    if (_hasArrived) return;

    final distance = Geolocator.distanceBetween(
      userLocation.latitude,
      userLocation.longitude,
      _destination.latitude,
      _destination.longitude
    );
    print('Jarak ke tujuan: ${distance.toStringAsFixed(1)} meter');
    if (distance <= _arrivalThreshold) {
      _hasArrived = true;
      _positionStream?.cancel();
      Get.to(() => ArrivalScreens(monument: monument));
    }
  }

  @override
  void onClose() {
    _positionStream?.cancel();
    mapController?.dispose();
    super.onClose();
  }
}
