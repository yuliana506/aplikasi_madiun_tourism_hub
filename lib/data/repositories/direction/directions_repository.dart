import 'dart:convert';

import 'package:aplikasi_magang/data/repositories/direction/route_step.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:google_polyline_algorithm/google_polyline_algorithm.dart';
import 'package:http/http.dart' as http;

class DirectionsResult {
  DirectionsResult({
    required this.polylinePoints,
    required this.distanceText,
    required this.durationText,
    required this.steps,
  });
  final List<LatLng> polylinePoints;
  final String distanceText;
  final String durationText;
  final List<RouteStep> steps;
}

class DirectionsRepository {
  static const _apiKey = 'AIzaSyCXbjT2Dvhzg3kZkXGqgrlZhoe3s6T3HFI';
  static const _baseUrl =
      'https://routes.googleapis.com/directions/v2:computeRoutes';
  static const _fieldMask = [
    'routes.duration',
    'routes.distanceMeters',
    'routes.polyline.encodedPolyline',
    'routes.legs.steps.navigationInstruction',
    'routes.legs.steps.distanceMeters',
    'routes.legs.steps.startLocation',
    'routes.legs.steps.endLocation',
  ];

  Future<DirectionsResult?> getDirections({
    required LatLng origin,
    required LatLng destination,
  }) async {
    final url = Uri.parse(_baseUrl);

    final body = jsonEncode({
      'origin': {
        'location': {
          'latLng': {
            'latitude': origin.latitude,
            'longitude': origin.longitude,
          },
        },
      },
      'destination': {
        'location': {
          'latLng': {
            'latitude': destination.latitude,
            'longitude': destination.longitude,
          },
        },
      },

      'travelMode': 'WALK',
    });
    final response = await http
        .post(
          url,
          headers: {
            'Content-Type': 'application/json',
            'X-Goog-Api-Key': _apiKey,
            // field mask WAJIB diisi, kalau tidak Routes API menolak request
            'X-Goog-FieldMask': _fieldMask.join(','),
          },
          body: body,
        )
        .timeout(const Duration(seconds: 15));

    if (response.statusCode != 200) {
      throw Exception(
        'Gagal mengambil rute (${response.statusCode}): ${response.body}',
      );
    }
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    print('RAM ROUTES RESPONSE : ${response.body}');
    final routes = data['routes'] as List?;

    if (routes == null || routes.isEmpty) return null;

    final route = routes.first as Map<String, dynamic>;
    final encodedPolyline = route['polyline']['encodedPolyline'] as String;
    final decodedPoints = decodePolyline(encodedPolyline);
    final points = decodedPoints
        .map((point) => LatLng(point[0].toDouble(), point[1].toDouble()))
        .toList();

    final legs = route['legs'] as List? ?? [];
    final rawSteps = legs.isNotEmpty
        ? (legs.first['steps'] as List? ?? [])
        : [];
    final steps = rawSteps
        .map((step) => RouteStep.fromJson(step as Map<String, dynamic>))
        .toList();

    final distanceMeters = route['distanceMeters'] as int;
    final durationSeconds = int.parse(
      (route['duration'] as String).replaceAll('s', ''),
    );

    return DirectionsResult(
      polylinePoints: points,
      distanceText: _formatDistance(distanceMeters),
      durationText: _formatDuration(durationSeconds),
      steps: steps,
    );
  }

  String _formatDistance(int meters) {
    if (meters < 1000) return '$meters m';
    return '${(meters / 1000).toStringAsFixed(1)} km';
  }

  String _formatDuration(int seconds) {
    final minutes = (seconds / 60).round();
    if (minutes < 60) return '$minutes menit';
    final hours = minutes ~/ 60;
    final remainingMinutes = minutes % 60;
    return '$hours jam $remainingMinutes menit';
  }
}
