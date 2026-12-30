import 'dart:async';
import 'dart:isolate';
import 'dart:math';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image/image.dart' as img;

import '../core/theme/pm_colors.dart';
import '../core/theme/pm_shadows.dart';
import '../core/theme/pm_text.dart';
import '../core/widgets/pm_logo.dart';
import '../data/media_store.dart' show maxPhotoSide;
import '../data/settings_store.dart';
import 'stamp_design.dart';
import 'stamp_geometry.dart';
import 'stamp_painter.dart';
import 'stamp_view.dart';

/// The stamp's photo can no longer be read.
class StampPhotoMissing implements Exception {
  const StampPhotoMissing(this.cause);

  final Object cause;

  @override
  String toString() => 'StampPhotoMissing: $cause';
}

/// "Made with POSTMARK", in the app's language, under a free user's stamps.
@immutable
class StampLabel {
  const StampLabel(this.text, [this.direction = TextDirection.ltr]);

  final String text;
  final TextDirection direction;
}

/// A picture made for Instagram: the stamp in the middle of its paper colour.
enum ShareCard {
  /// Instagram puts its own buttons over the top and bottom 250 px.
  story(Size(1080, 1920), 250),
  post(Size(1080, 1350), 60);

  const ShareCard(this.size, this.margin);

  final Size size;

  /// Kept free above the stamp, and below the label.
  final double margin;
}

/// Makes the picture of a stamp that leaves the app.
class StampExporter {
  const StampExporter(this.photoOf);

  final ImageProvider Function(StampDesign design) photoOf;

  /// Longest side of the stamp in pixels.
  static const freeSide = 1080, premiumSide = 3000;

  static const _colors = PmColors();

  /// The stamp alone, with [label] below it if there is one. Throws
  /// [StampPhotoMissing] if its photo cannot be read.
  Future<Uint8List> render(
    StampDesign design, {
    required int number,
    required ExportFormat format,
    required bool hiRes,
    StampLabel? label,
  }) async {
    final side = hiRes ? premiumSide : freeSide;
    final units = StampGeometry.of(design).size;
    final stamp = Size(
      (units.width * side / units.longestSide).roundToDouble(),
      (units.height * side / units.longestSide).roundToDouble(),
    );
    final mark = label == null ? null : _Mark(label, side / freeSide);
    final gap = 28 * side / freeSide;
    final width = max(stamp.width, mark?.size.width ?? 0).ceil();
    final height = (stamp.height + (mark == null ? 0 : gap + mark.size.height)).ceil();
    final photo = await _photo(design, stamp);
    try {
      return await _picture(width, height, format, hiRes ? 95 : 90, (canvas) {
        if (format == ExportFormat.jpeg) canvas.drawColor(const Color(0xFFFFFFFF), BlendMode.src);
        // Whole pixels, so that the stamp is as sharp as without a label.
        final at = Offset(((width - stamp.width) / 2).floorToDouble(), 0);
        _stamp(canvas, at & stamp, design, number, photo);
        mark?.paint(canvas, Offset((width - mark.size.width) / 2, stamp.height + gap));
      });
    } finally {
      photo.dispose();
    }
  }

  /// The stamp as an Instagram picture, always a JPEG. Throws
  /// [StampPhotoMissing] if its photo cannot be read.
  Future<Uint8List> renderCard(
    StampDesign design, {
    required int number,
    required ShareCard card,
    StampLabel? label,
  }) async {
    final mark = label == null ? null : _Mark(label, 1);
    final bottom = card.size.height - card.margin;
    final room = Rect.fromLTRB(
      90,
      card.margin,
      card.size.width - 90,
      mark == null ? bottom : bottom - mark.size.height - 70,
    );
    final stamp = applyBoxFit(BoxFit.contain, StampGeometry.of(design).size, room.size).destination;
    final place = Alignment.center.inscribe(stamp, room);
    final photo = await _photo(design, stamp);
    try {
      return await _picture(card.size.width.toInt(), card.size.height.toInt(), ExportFormat.jpeg, 95, (canvas) {
        canvas.drawColor(design.paper, BlendMode.src);
        _stamp(canvas, place, design, number, photo, _cardShadows);
        mark?.paint(canvas, Offset((card.size.width - mark.size.width) / 2, bottom - mark.size.height));
      });
    } finally {
      photo.dispose();
    }
  }

  /// Lifts the stamp off a background of its own colour.
  static final _cardShadows = [cssShadow(12, 36, .16, spread: -8), cssShadow(2, 8, .10)];

  void _stamp(Canvas canvas, Rect place, StampDesign design, int number, ui.Image photo,
      [List<BoxShadow> shadows = const []]) {
    canvas
      ..save()
      ..translate(place.left, place.top);
    StampPainter(design: design, number: number, photo: photo, shadows: shadows).paint(canvas, place.size);
    canvas.restore();
  }

  /// The photo, no larger than this picture can use.
  Future<ui.Image> _photo(StampDesign design, Size stamp) {
    final done = Completer<ui.Image>();
    final side = min(maxPhotoSide, (stamp.longestSide * design.photoScale * 2).ceil());
    final source = ResizeImage(photoOf(design), width: side, height: side, policy: ResizeImagePolicy.fit);
    final stream = source.resolve(ImageConfiguration.empty);
    late final ImageStreamListener listener;
    void end() {
      stream.removeListener(listener);
      // Large, and hardly ever needed twice.
      unawaited(source.evict());
    }

    listener = ImageStreamListener(
      (info, _) {
        if (!done.isCompleted) done.complete(info.image.clone());
        info.dispose();
        end();
      },
      onError: (error, _) {
        if (!done.isCompleted) done.completeError(StampPhotoMissing(error));
        end();
      },
    );
    stream.addListener(listener);
    return done.future;
  }

  static Future<Uint8List> _picture(
    int width,
    int height,
    ExportFormat format,
    int jpegQuality,
    void Function(Canvas canvas) paint,
  ) async {
    final recorder = ui.PictureRecorder();
    paint(Canvas(recorder));
    final picture = recorder.endRecording();
    ui.Image? image;
    try {
      image = await picture.toImage(width, height);
      if (format == ExportFormat.png) {
        return (await image.toByteData(format: ui.ImageByteFormat.png))!.buffer.asUint8List();
      }
      final pixels = (await image.toByteData())!.buffer.asUint8List();
      return await _jpeg(pixels, width, height, jpegQuality);
    } finally {
      image?.dispose();
      picture.dispose();
    }
  }

  static Future<Uint8List> _jpeg(Uint8List rgba, int width, int height, int quality) => Isolate.run(
        () => img.encodeJpg(
          img.Image.fromBytes(width: width, height: height, bytes: rgba.buffer, numChannels: 4),
          quality: quality,
        ),
      );
}

/// The label drawn: the logo and the words on a small white plate, which can
/// be read on any background.
class _Mark {
  _Mark(StampLabel label, this.scale)
      : text = TextPainter(
          text: TextSpan(
            text: label.text,
            style: TextStyle(
              fontFamily: PmText.sans,
              fontSize: 27,
              height: 1.3,
              color: StampExporter._colors.onSurface,
            ).weight(FontWeight.w600),
          ),
          textDirection: label.direction,
          maxLines: 1,
        )..layout();

  final TextPainter text;
  final double scale;

  static const _logo = Size(30, 36), _padding = 22.0, _space = 10.0, _height = 60.0;

  double get _width => _padding * 2 + _logo.width + _space + text.width;
  Size get size => Size(_width, _height) * scale;

  void paint(Canvas canvas, Offset at) {
    final plate = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, _width, _height).deflate(.75),
      const Radius.circular(_height / 2),
    );
    final rightToLeft = text.textDirection == TextDirection.rtl;
    final logoAt = rightToLeft ? _width - _padding - _logo.width : _padding;
    final textAt = rightToLeft ? _padding : _padding + _logo.width + _space;
    canvas
      ..save()
      ..translate(at.dx, at.dy)
      ..scale(scale)
      ..drawRRect(plate, Paint()..color = StampExporter._colors.surface)
      ..drawRRect(
        plate,
        Paint()
          ..color = StampExporter._colors.outlineVariant
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5,
      )
      ..save()
      ..translate(logoAt, (_height - _logo.height) / 2);
    PmLogoPainter(StampExporter._colors, StampExporter._colors.accent).paint(canvas, _logo);
    canvas.restore();
    text.paint(canvas, Offset(textAt, (_height - text.height) / 2));
    canvas.restore();
  }
}

final stampExporterProvider = Provider<StampExporter>((ref) => StampExporter(ref.watch(imageProviderFor)));
