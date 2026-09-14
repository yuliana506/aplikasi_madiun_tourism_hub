import 'package:google_maps_flutter/google_maps_flutter.dart';

class RouteStep {
  final String instruction;
    final String maneuver;
    
  final int distanceMeters;
  final LatLng startLocation;
  final LatLng endLocation;

  RouteStep({
    required this.instruction,
  
    required this.distanceMeters,
    required this.startLocation,
    required this.endLocation, required this.maneuver,
  });

  factory RouteStep.fromJson(Map<String, dynamic> json){
    final start = json['startLocation']['latLng'];
    final end = json['endLocation']['latLng'];
    final navInstructions = json['navigationInstruction'] as Map<String, dynamic>?;

    final maneuver = navInstructions?['maneuver'] as String? ?? 'UNKNOWN';
    final rawInstruction = navInstructions?['instructions'] as String?;
    return RouteStep(
    instruction: (rawInstruction != null && rawInstruction.isNotEmpty)
     ?rawInstruction
     : _fallbackInstructionFor(maneuver),
    distanceMeters: json['distanceMeters'] as int? ??0, 
    startLocation: LatLng(start['latitude'], start['longitude']),
    endLocation: LatLng(end['latitude'], end['longitude']), 
    maneuver: maneuver);
  }

  static String _fallbackInstructionFor(String maneuver) {
     switch (maneuver) {
      case 'DEPART':
        return 'Mulai perjalanan';
      case 'TURN_LEFT':
        return 'Belok kiri';
      case 'TURN_RIGHT':
        return 'Belok kanan';
      case 'TURN_SLIGHT_LEFT':
        return 'Belok sedikit ke kiri';
      case 'TURN_SLIGHT_RIGHT':
        return 'Belok sedikit ke kanan';
      case 'TURN_SHARP_LEFT':
        return 'Belok tajam ke kiri';
      case 'TURN_SHARP_RIGHT':
        return 'Belok tajam ke kanan';
      case 'UTURN_LEFT':
      case 'UTURN_RIGHT':
        return 'Putar balik';
      case 'STRAIGHT':
        return 'Lurus terus';
      case 'ARRIVE':
      case 'ARRIVE_LEFT':
      case 'ARRIVE_RIGHT':
        return 'Anda sudah sampai di tujuan';
      case 'ROUNDABOUT_LEFT':
      case 'ROUNDABOUT_RIGHT':
        return 'Ambil bundaran';
      default:
        return 'Lanjutkan perjalanan';
    }
  }
}
