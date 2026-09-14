
import 'package:aplikasi_magang/common/widgets/curvewidgets/curve_widget.dart';
import 'package:flutter/material.dart';

class CcurveEdgeWidget extends StatelessWidget {
  const CcurveEdgeWidget({
    super.key, this.child,
  });

  final Widget? child;
  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: CcustomCurveEdges(),
      child: child,
    );
  }
}