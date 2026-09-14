// import 'dart:typed_data';
// import 'dart:ui' as ui;

// import 'package:flutter/material.dart';
// import 'package:flutter/rendering.dart';
// import 'package:flutter/scheduler.dart';

// class WidgetToImageConverter {
//   WidgetToImageConverter._();
  
//   // fungsi untuk render widget ke png bytes secara offcreen.
//   static Future<Uint8List> convert(Widget widget, double logicalSize) async{
//     final repaintBoundary = RenderRepaintBoundary();
//     final view = WidgetsBinding.instance.platformDispatcher.views.first;
//     final pixelRatio = view.devicePixelRatio;

//     final renderView = RenderView(
//       view: view,
//       child: RenderPositionedBox(
//         alignment: Alignment.center,
//         child: repaintBoundary,
//       ),
//       configuration: ViewConfiguration(
//         logicalConstraints: BoxConstraints.tight(Size(logicalSize, logicalSize)),
//         devicePixelRatio: pixelRatio
//       )
//       );

//       final pipelineOwner = PipelineOwner()..rootNode = renderView;
//       renderView.prepareInitialFrame();

//       final buildOwner = BuildOwner(focusManager: FocusManager());
//       final rootElement = RenderObjectToWidgetAdapter<RenderBox>(container: repaintBoundary,
//       child: Directionality(
//         textDirection: TextDirection.ltr, 
//         child: widget),
//         ).attachToRenderTree(buildOwner);

//       buildOwner.buildScope(rootElement);
//       buildOwner.finalizeTree();

//       pipelineOwner.flushLayout();
//       pipelineOwner.flushCompositingBits();
//       pipelineOwner.flushPaint();

//       await SchedulerBinding.instance.endOfFrame;


//       final image = await repaintBoundary.toImage(pixelRatio: pixelRatio);
//       final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
//       return byteData!.buffer.asUint8List();
//   }
// }