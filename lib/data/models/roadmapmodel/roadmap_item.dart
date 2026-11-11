import 'package:aplikasi_magang/util/API/api_endpoint.dart';

enum RoadmapStatus { completed, unlocked, locked }

class RoadmapItem {
  final int id;
  final String name;
  final String? imageurl;
  final double? latitude;
  final double? longitude;
  final int sequence;
  final RoadmapStatus status;
  final String? description;

  RoadmapItem({
    required this.id,
    required this.name,
    required this.imageurl,
    required this.latitude,
    required this.longitude,
    required this.sequence,
    required this.status, 
    this.description,
  });

  factory RoadmapItem.fromJson(Map<String,dynamic> json){
    return RoadmapItem(
      id: json['id'], 
      name: json['name'], 
      imageurl: _resolveImage(json['image_url']), 
      description: json['description'],
      latitude: json['latitude'] != null ? double.parse(json['latitude'].toString()) : null, 
      longitude:  json['longitude'] != null ? double.parse(json['longitude'].toString()) : null, 
      sequence: json['sequence'], 
      status: _parseStatus(json['status']));
  }

  static RoadmapStatus _parseStatus(String? value) {
    switch (value) {
      case 'completed':
        return RoadmapStatus.completed;
      case 'unlocked':
      return RoadmapStatus.unlocked;
      default:
      return RoadmapStatus.locked;
    }
  }

  static String? _resolveImage(String? rawUrl) {
    if (rawUrl == null || rawUrl.isEmpty) return null;
    
    if ( rawUrl.startsWith('http://') || rawUrl.startsWith('https://')){
      return rawUrl;
    };

    final path = rawUrl.startsWith('/') ? rawUrl : '/$rawUrl';
  return '${ApiEndpoint.host}$path';
  }

  
}
