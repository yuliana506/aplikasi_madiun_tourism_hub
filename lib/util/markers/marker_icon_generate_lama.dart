// import 'package:aplikasi_magang/util/markers/circle_marker_avatar.dart';
// import 'package:aplikasi_magang/util/markers/widget_to_image_converter.dart';
// import 'package:flutter/material.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:http/http.dart' as http;

// class MarkerIconGenerator {
//   MarkerIconGenerator._();

//   static final Map<String, BitmapDescriptor> _cache = {};

//   // generate marker bulat dengan foto + border hijau
//   static Future<BitmapDescriptor> generateCircleMarker({
//     required String cacheKey,
//     required String? imageUrl,
//     double size = 110,
//     Color borderColor = const Color(0xFF2E8B3D),
//     double borderWidth = 5,
//     String fallbackAssetPath = 'assets/catalog/catalog_1.jpg',
//   }) async {
//     if (_cache.containsKey(cacheKey)) {
//       return _cache[cacheKey]!;
//     }

//     final imageProvider = await _resolveImageProvider(
//       imageUrl,
//       fallbackAssetPath,
//     );

//     final widget = CircleMarkerAvatar(
//       imageProvider: imageProvider,
//       sizes: size,
//       borderColor: borderColor,
//       borderWidth: borderWidth,
//     );

//     final bytes = await WidgetToImageConverter.convert(widget, size);
//     final descriptor = BitmapDescriptor.bytes(bytes);

//     _cache[cacheKey] = descriptor;
//     return descriptor;
//   }

//   static Future<ImageProvider> _resolveImageProvider(
//     String? imageUrl,
//     String fallbackAssetPath,
//   ) async {
//     if (imageUrl == null || imageUrl.isEmpty) {
//       return AssetImage(fallbackAssetPath);
//     }

//     try {
//       final response = await http
//           .get(Uri.parse(imageUrl))
//           .timeout(const Duration(seconds: 10));
//           if (response.statusCode == 200) {
//             return MemoryImage(response.bodyBytes);
//           }
//           return AssetImage(fallbackAssetPath);
//     } catch (_) {
//       return AssetImage(fallbackAssetPath);
//     }
//   }

//   static void clearCache() => _cache.clear();
// }
