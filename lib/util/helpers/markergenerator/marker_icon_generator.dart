// import 'dart:ui' as ui;

// import 'package:aplikasi_magang/util/constants/colors.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/rendering.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';

// class MarkerIconGenerator {
//   static Future<BitmapDescriptor> createCircleMarker({
//     required String imageUrl,
//     double sizes = 100,
//   }) async {
//     final repaintKey = GlobalKey();

//     final widget = RepaintBoundary(
//       key: repaintKey,
//       child: Material(
//         color: Colors.transparent,
//         child: Container(
//           width: sizes,
//           height: sizes,
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             border: Border.all(color: Ccolors.primary, width: 4),
//             image: DecorationImage(
//               image: NetworkImage(imageUrl),
//               fit: BoxFit.cover)
//           ),
//         ),
//       ),
//     );

//     // render widget ke image lewat offscreens pipeline
//     final renderView = _renderWidgetOffscreen(widget, sizes);
//     await Future.delayed(const Duration(milliseconds: 50));

//     final boundary = renderView.findRenderObject() as RenderRepaintBoundary?;
//     final image = await boundary!.toImage(pixelRatio: 2.0);
//     final byteData = await image.toByteData(format: ui.ImageByteFormat.png);

//     return BitmapDescriptor.fromBytes(byteData!.buffer.asUint8List());
//   }
// }