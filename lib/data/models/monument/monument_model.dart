import 'package:aplikasi_magang/util/API/api_endpoint.dart';

class MonumentModel {
  final int id;
  final String name;
  final String? originRegion;
  final String? historyDescription;
  final String? imageUrl;
  final double? latitude;
  final double? longitude;
  final double? averageRating;
  final int? totalLikes;
  final int? totalCommented;

  MonumentModel({
    required this.id,
    required this.name,
    this.originRegion,
    this.historyDescription,
    this.imageUrl,
    this.latitude,
    this.longitude,
    this.averageRating,
    this.totalLikes,
    this.totalCommented,
  });

  factory MonumentModel.fromJson(Map<String, dynamic> json) => MonumentModel(
    id: json["id"] is int ? json["id"] : int.parse(json["id"].toString()),
    name: json["name"]?.toString() ?? '',
    originRegion: json["origin_region"],
    historyDescription: json["history_description"],
    imageUrl: _resolveImage(json["image_url"]),
    latitude: json['latitude'] != null
        ? double.parse(json['latitude'].toString())
        : null,
    longitude: json['longitude'] != null
        ? double.parse(json['longitude'].toString())
        : null,
    averageRating: json["average_rating"] != null
        ? double.parse(json['average_rating'].toString())
        : null,
    totalLikes: json["total_likes"] != null
        ? int.parse(json['total_likes'].toString())
        : null,
    totalCommented: json["total_comment"] != null
        ? int.parse(json['total_comment'].toString())
        :null,
        
  );

  static String? _resolveImage(String? rawUrl) {
    if (rawUrl == null || rawUrl.isEmpty) return null;

    if (rawUrl.startsWith('http://') || rawUrl.startsWith('https://')) {
      return rawUrl;
    }

    // versi emulator
    // return 'http://10.0.2.2$rawUrl';

  final path = rawUrl.startsWith('/') ? rawUrl : '/$rawUrl';
  return '${ApiEndpoint.host}$path';
  }
}
