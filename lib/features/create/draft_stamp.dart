import 'dart:math';

import 'package:flutter/widgets.dart';

import '../../core/theme/pm_shadows.dart';
import '../../stamp/stamp_design.dart';
import '../../stamp/stamp_geometry.dart';
import '../../stamp/stamp_view.dart';

/// The stamp at the size Stamp Setup and Save Stamp show it.
class DraftStamp extends StatelessWidget {
  const DraftStamp({
    super.key,
    required this.design,
    required this.number,
    required this.shadows,
    this.onAdjust,
  });

  final StampDesign design;
  final int number;

  /// CSS values in pixels: y, blur, opacity, spread.
  final List<(double, double, double, double)> shadows;
  final void Function(StampDesign Function(StampDesign design) change)? onAdjust;

  @override
  Widget build(BuildContext context) {
    final stamp = StampGeometry.of(design).size;
    // The mockup's widths; a custom size gets the largest that fits the stage.
    final width = design.customSize != null
        ? min(208.0, 224 * stamp.width / stamp.height)
        : switch (design.shape) {
            StampShape.portrait => 144.0,
            StampShape.landscape => 208.0,
            StampShape.square => 160.0,
            StampShape.circle => 176.0,
          };
    final units = stamp.width / width;
    return StampView(
      design: design,
      number: number,
      width: width,
      onAdjust: onAdjust,
      shadows: [
        for (final (y, blur, opacity, spread) in shadows)
          cssShadow(y * units, blur * units, opacity, spread: spread * units),
      ],
    );
  }
}
