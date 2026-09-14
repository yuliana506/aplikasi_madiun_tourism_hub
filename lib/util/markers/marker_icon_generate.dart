import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;

class MarkerIconGenerate {
  MarkerIconGenerate._();
  static final Map<String, BitmapDescriptor> _cache = {};
  static Future<BitmapDescriptor> generateCircleMarker({
    required String cacheKey,
    required String? imageUrl,
    double size = 110,
    Color borderColor = const Color(0xFF2E8B3D),
    double borderWidth = 5,
    String fallbackAssetPath = 'assets/images/catalog/placeholder.png',
  }) async {
    if (_cache.containsKey(cacheKey)) {
      return _cache[cacheKey]!;
    }

    final imageBytes = await _resolveImageProvider(imageUrl, fallbackAssetPath);
    final decodedImage = await _decodeImage(imageBytes);

    final pngBytes = await _drawCircleMarker(
      image: decodedImage,
      size: size,
      borderColor: borderColor,
      borderWidth: borderWidth,
    );

    final descriptor = BitmapDescriptor.bytes(pngBytes);
    _cache[cacheKey] = descriptor;
    return descriptor;
  }

  static Future<Uint8List> _resolveImageProvider(
    String? imageUrl,
    String fallbackAssetPath,
  ) async {
    if (imageUrl != null && imageUrl.isNotEmpty) {
      try {
        final response = await http
            .get(Uri.parse(imageUrl))
            .timeout(const Duration(seconds: 10));
        if (response.statusCode == 200) {
          return response.bodyBytes;
        }
      } catch (_) {}
    }
    final byteData = await rootBundle.load(fallbackAssetPath);
    return byteData.buffer.asUint8List();
  }

  static Future<ui.Image> _decodeImage(Uint8List bytes) async {
    final codec = await ui.instantiateImageCodec(bytes);
    final frame = await codec.getNextFrame();
    return frame.image;
  }

  static Future<Uint8List> _drawCircleMarker({
    required ui.Image image,
    required double size,
    required Color borderColor,
    required double borderWidth,
  }) async {
    final recorder = ui.PictureRecorder();
    final canvas = ui.Canvas(recorder);
    final radius = size / 2;
    final innerRadius = radius - borderWidth;
    final center = ui.Offset(radius, radius);

    canvas.save();
    canvas.clipPath(
      ui.Path()
        ..addOval(ui.Rect.fromCircle(center: center, radius: innerRadius)),
    );
    final srcRect = _coverSourceRect(image, innerRadius * 2);
    final dstRect = ui.Rect.fromCircle(center: center, radius: innerRadius);
    canvas.drawImageRect(image, srcRect, dstRect, ui.Paint());
    canvas.restore();

    final borderpain = ui.Paint()
      ..color = borderColor
      ..style = ui.PaintingStyle.stroke
      ..strokeWidth = borderWidth;
    canvas.drawCircle(center, radius - borderWidth / 2, borderpain);

    final picture = recorder.endRecording();
    final renderImage = await picture.toImage(size.toInt(), size.toInt());
    final byteData = await renderImage.toByteData(
      format: ui.ImageByteFormat.png,
    );
    return byteData!.buffer.asUint8List();
  }

  static ui.Rect _coverSourceRect(ui.Image image, double targetSize) {
    final imgWidth = image.width.toDouble();
    final imgHeight = image.height.toDouble();

    double srcSize;
    double srcX, srcY;
    if (imgWidth > imgHeight) {
      srcSize = imgHeight;
      srcX = (imgWidth - srcSize) / 2;
      srcY = 0;
    } else {
      srcSize = imgWidth;
      srcX = 0;
      srcY = (imgHeight - srcSize) / 2;
    }

    return ui.Rect.fromLTWH(srcX, srcY, srcSize, srcSize);
  }

  static void clearCache() => _cache.clear();
}
