import 'package:aplikasi_magang/util/API/api_endpoint.dart';

class EventModel {
  final int id;
  final int monumentId;
  final String title;
  final String? bannerImage;
  final String? locationName;
  final double? latitude;
  final double? longitude;
  final DateTime startDate;
  final DateTime endDate;
  final String? description;

  EventModel({
    required this.id,
    required this.monumentId,
    required this.title,
    this.bannerImage,
    this.locationName,
    this.latitude,
    this.longitude,
    required this.startDate,
    required this.endDate,
    this.description,
  });

  factory EventModel.fromJson(Map<String, dynamic> json) {
  return EventModel(
    id: json['id'],
    monumentId: int.parse(json['monument_id'].toString()),
    title: json['title'],
    bannerImage: _resolveImageUrl(json['banner_image']),
    locationName: json['location_name'],
    latitude: json['latitude'] != null ? double.parse(json['latitude'].toString()) : null,
    longitude: json['longitude'] != null ? double.parse(json['longitude'].toString()) : null,
    startDate: DateTime.parse(json['start_date']),
    endDate: DateTime.parse(json['end_date']),
    description: json['description'],
  );
}

static String? _resolveImageUrl(String? rawUrl) {
  if (rawUrl == null || rawUrl.isEmpty) return null;

  // Kalau sudah URL lengkap (http/https), pakai langsung tanpa digabung
  if (rawUrl.startsWith('http://') || rawUrl.startsWith('https://')) {
    return rawUrl;
  }

  final path = rawUrl.startsWith('/') ? rawUrl : '/$rawUrl';
  return '${ApiEndpoint.host}$path';
}
}
