import 'dart:math';
import 'dart:ui';

import '../core/widgets/perforated_paper.dart';
import 'stamp_design.dart';

/// Where everything sits on a stamp, in stamp units: the editor mockup's CSS
/// pixels, where a portrait stamp is 208 × 322.
class StampGeometry {
  StampGeometry._({
    required this.size,
    required this.round,
    required this.edge,
    required this.frame,
    required this.topRow,
    required this.photo,
    required this.caption,
    required this.perforations,
    required this.outline,
  });

  factory StampGeometry.of(StampDesign d) {
    // A custom size that is not 1:1 cannot be a circle, so it is a rectangle.
    final round = d.shape == StampShape.circle && d.photoAspect == 1;
    final hasTopRow = d.layout != StampLayout.full;
    if (round) {
      const band = 23.0;
      const photo = Rect.fromLTWH(_inset + band, _inset + band, 168, 168);
      return StampGeometry._build(
        d,
        size: const Size.square(168 + 2 * (_inset + band)),
        round: true,
        topRow: hasTopRow ? Rect.fromLTWH(photo.left, _inset, photo.width, band) : null,
        photo: photo,
        caption: Rect.fromLTWH(photo.left, photo.bottom, photo.width, band),
      );
    }

    final width = d.customSize != null
        // The same area as the portrait photo, but never too narrow for text.
        ? max(sqrt(168 * 224 * d.photoAspect), 96.0)
        : switch (d.shape) {
            StampShape.portrait => 168.0,
            StampShape.landscape => 260.0,
            StampShape.square || StampShape.circle => 191.0,
          };
    var y = _inset;
    Rect row(double height) {
      final rect = Rect.fromLTWH(_inset, y, width, height);
      y += height + _gap;
      return rect;
    }

    final photoHeight = width / d.photoAspect;
    final Rect? topRow;
    final Rect photo, caption;
    if (d.layout == StampLayout.editorial) {
      caption = row(_captionHeight);
      photo = row(photoHeight);
      topRow = row(_topRowHeight);
    } else {
      topRow = hasTopRow ? row(_topRowHeight) : null;
      photo = row(photoHeight);
      caption = row(_captionHeight);
    }
    return StampGeometry._build(
      d,
      size: Size(width + 2 * _inset, y - _gap + _inset),
      round: false,
      topRow: topRow,
      photo: photo,
      caption: caption,
    );
  }

  factory StampGeometry._build(
    StampDesign d, {
    required Size size,
    required bool round,
    required Rect? topRow,
    required Rect photo,
    required Rect caption,
  }) {
    final full = Offset.zero & size;
    // Scallops stick out, so the paper they grow from is smaller.
    final edge = d.edge == EdgeStyle.scalloped ? full.deflate(_scallop) : full;
    final perforations = <List<Offset>>[];
    final base = Path();
    round ? base.addOval(edge) : base.addRect(edge);
    var outline = base;
    if (perforation(d.edge) case (final radius, final pitch)?) {
      perforations.addAll(round ? [_around(edge, pitch)] : _sides(edge, pitch));
      final holes = Path();
      for (final p in perforations.expand((side) => side)) {
        holes.addOval(Rect.fromCircle(center: p, radius: radius));
      }
      outline = Path.combine(
        d.edge == EdgeStyle.scalloped ? PathOperation.union : PathOperation.difference,
        base,
        holes,
      );
    }
    return StampGeometry._(
      size: size,
      round: round,
      edge: edge,
      frame: full.deflate(10),
      topRow: topRow,
      photo: photo,
      caption: caption,
      perforations: perforations,
      outline: outline,
    );
  }

  /// Paper border 1, padding 10, frame line 1, padding 8.
  static const _inset = 20.0;
  static const _gap = 8.0, _topRowHeight = 12.0, _captionHeight = 30.0, _scallop = 6.0;

  /// Radius and spacing of an edge's notches; null when the edge is straight.
  static (double radius, double pitch)? perforation(EdgeStyle edge) => switch (edge) {
        EdgeStyle.classicPerf => (4, 12.5),
        EdgeStyle.finePerf => (2.5, 8),
        EdgeStyle.scalloped => (_scallop, 12),
        EdgeStyle.straight => null,
      };

  static List<List<Offset>> _sides(Rect r, double pitch) => [
        perforationsAlong(r.topLeft, r.topRight, pitch),
        perforationsAlong(r.topRight, r.bottomRight, pitch),
        perforationsAlong(r.bottomLeft, r.bottomRight, pitch),
        perforationsAlong(r.topLeft, r.bottomLeft, pitch),
      ];

  static List<Offset> _around(Rect r, double pitch) {
    final radius = r.width / 2;
    final count = (2 * pi * radius / pitch).round();
    return [for (var i = 0; i < count; i++) r.center + Offset.fromDirection(2 * pi * i / count, radius)];
  }

  final Size size;

  /// True for a circular stamp, whose photo is round and whose text is curved.
  final bool round;

  /// The line the perforations are centred on.
  final Rect edge;

  /// Outer edge of the decorative frame.
  final Rect frame;

  /// Null in the full-photo layout.
  final Rect? topRow;
  final Rect photo, caption;

  /// Notch centres, one list per side, or a single list around a circle.
  final List<List<Offset>> perforations;

  /// The paper's shape. Perforations are real holes in it.
  final Path outline;
}

/// Where a photo is drawn: [rect] is its bounds on the stamp after turning, and
/// [spare] how far its centre may move from the window's centre on each axis.
typedef PhotoPlacement = ({Rect rect, Offset spare});

PhotoPlacement placePhoto(StampDesign d, Rect window, Size image) {
  final turned = d.quarterTurns.isOdd ? image.flipped : image;
  final across = window.width / turned.width, down = window.height / turned.height;
  final fitted = d.framing == PhotoFraming.fill ? max(across, down) : min(across, down);
  final size = turned * (fitted * d.photoScale);
  final spare = Offset(
    max(0, (size.width - window.width) / 2),
    max(0, (size.height - window.height) / 2),
  );
  final offset = clampPhotoOffset(d.photoOffset);
  return (
    rect: Rect.fromCenter(
      center: window.center + offset.scale(spare.dx, spare.dy),
      width: size.width,
      height: size.height,
    ),
    spare: spare,
  );
}

/// Offsets run from −1 to 1, where 1 puts the photo's edge on the window's.
Offset clampPhotoOffset(Offset o) => Offset(o.dx.clamp(-1.0, 1.0), o.dy.clamp(-1.0, 1.0));

/// The new `photoOffset` after dragging by [delta] stamp units.
Offset panPhoto(StampDesign d, Rect window, Size image, Offset delta) {
  final spare = placePhoto(d, window, image).spare;
  final from = clampPhotoOffset(d.photoOffset);
  return clampPhotoOffset(Offset(
    spare.dx < .01 ? from.dx : from.dx + delta.dx / spare.dx,
    spare.dy < .01 ? from.dy : from.dy + delta.dy / spare.dy,
  ));
}
