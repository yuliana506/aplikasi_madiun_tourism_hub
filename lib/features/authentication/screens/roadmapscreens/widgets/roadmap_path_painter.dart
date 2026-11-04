import 'package:aplikasi_magang/data/models/roadmapmodel/roadmap_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';

class RoadmapLayout {
  RoadmapLayout._();

  static const double rowHeight = 200;
  static const double avatarSize = 110;
  static const double sidePadding = 24;

  static bool isAvatarOnRight(int index) => index.isEven;

  static double avatarCenterX(int index, double width) {
    return isAvatarOnRight(index)
        ? width - sidePadding - avatarSize / 2
        : sidePadding + avatarSize / 2;
  }

  static double avatarCenterY(int index) => index * rowHeight + rowHeight / 2;
}

class RoadmapPathPainter extends CustomPainter {
  final List<RoadmapStatus> statuses;
  final Color activeColor;
  final Color lockedColor;

  static const double _strokewidth = 12;
  static const double _cornerRadius = 28;

  RoadmapPathPainter({
    required this.statuses,
    required this.activeColor,
    required this.lockedColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    for (var i = 0; i < statuses.length - 1; i++) {
      final nextIsOpen = statuses[i + 1] != RoadmapStatus.locked;

      final paint = Paint()
        ..color = nextIsOpen ? activeColor : lockedColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = _strokewidth
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;

      canvas.drawPath(_segmentBetween(i, i + 1, size.width), paint);
    }
  }

  Path _segmentBetween(int from, int to, double width) {
    final x1 = RoadmapLayout.avatarCenterX(from, width);
    final y1 = RoadmapLayout.avatarCenterY(from);
    final x2 = RoadmapLayout.avatarCenterX(to, width);
    final y2 = RoadmapLayout.avatarCenterY(to);

    final midY = (y1 + y2) / 2;
    final direction = x2 > x1 ? 1.0 : -1.0;
    const r = _cornerRadius;

    return Path()
      ..moveTo(x1, y1)
      ..lineTo(x1, midY - r)
      ..quadraticBezierTo(x1, midY, x1 + direction * r, midY)
      ..lineTo(x2 - direction * r, midY)
      ..quadraticBezierTo(x2, midY, x2, midY + r)
      ..lineTo(x2, y2);
  }

  @override
  bool shouldRepaint(RoadmapPathPainter old) {
    return !listEquals(old.statuses, statuses) ||
        old.activeColor != activeColor ||
        old.lockedColor != lockedColor;
  }
}
