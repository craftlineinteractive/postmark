import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../core/theme/pm_colors.dart';
import '../core/theme/pm_shadows.dart';
import '../core/theme/pm_text.dart';
import '../data/photo_import.dart';
import '../l10n/l10n.dart';
import 'stamp_design.dart';
import 'stamp_geometry.dart';
import 'stamp_painter.dart';
import 'template_catalog.dart';

/// A design's own photo, or its template's sample while it has none.
final imageProviderFor = Provider<ImageProvider Function(StampDesign)>(
  (ref) => (design) => ref.read(storedImageProvider)(design.photoHash ?? templateById(design.templateId).sampleAsset),
);

/// A stamp on screen, [width] logical pixels wide.
class StampView extends ConsumerStatefulWidget {
  const StampView({
    super.key,
    required this.design,
    required this.number,
    required this.width,
    this.photo,
    this.shadows = const [],
    this.onAdjust,
    this.onAdjustEnd,
    this.adjustFirst = true,
  }) : photoOnly = false;

  /// Only the photo, as large as its parent allows.
  const StampView.photoOnly({super.key, required this.design, this.width = 208, this.onAdjust})
      : number = 0,
        photo = null,
        shadows = const [],
        onAdjustEnd = null,
        adjustFirst = true,
        photoOnly = true;

  final StampDesign design;
  final int number;
  final double width;

  final bool photoOnly;

  /// Overrides the design's own photo.
  final ImageProvider? photo;

  /// In stamp units, so they scale with the stamp.
  final List<BoxShadow> shadows;

  /// When set, dragging and pinching move and zoom the photo in its window.
  /// Called with a change to apply to the newest design.
  final void Function(StampDesign Function(StampDesign design) change)? onAdjust;

  /// The fingers have left the photo.
  final VoidCallback? onAdjustEnd;

  /// Takes every touch before the page can scroll. Turn off where taps on the
  /// stamp matter and nothing scrolls.
  final bool adjustFirst;

  /// The shadow on Photo Review, and the default elsewhere.
  static final softShadow = [cssShadow(12, 26, .18, spread: -10), cssShadow(3, 8, .08, spread: -2)];

  @override
  ConsumerState<StampView> createState() => _StampViewState();
}

class _StampViewState extends ConsumerState<StampView> {
  ImageStream? _stream;
  late final _listener = ImageStreamListener(_onImage, onError: (_, _) => setState(() => _missing = true));
  ImageInfo? _info;
  bool _missing = false;
  (ImageProvider, int)? _asked;

  void _onImage(ImageInfo info, bool synchronous) {
    _info?.dispose();
    _info = info;
    // A cached photo arrives while build is still running, and is used by it.
    if (!synchronous) setState(() {});
  }

  void _resolve(StampGeometry geometry) {
    final scale = widget.width / geometry.size.width * MediaQuery.devicePixelRatioOf(context);
    // Twice the window leaves room for the part of the photo that is cut off.
    // Steps of 256 stop a pinch from decoding the photo again on every frame.
    final needed = geometry.photo.longestSide * scale * widget.design.photoScale * 2;
    final bound = (needed / 256).ceil() * 256;
    final source = widget.photo ?? ref.watch(imageProviderFor)(widget.design);
    // Asked once: a photo that failed would otherwise be tried on every build.
    if (_asked == (source, bound)) return;
    _asked = (source, bound);
    final stream = ResizeImage(source, width: bound, height: bound, policy: ResizeImagePolicy.fit)
        .resolve(createLocalImageConfiguration(context));
    // The old photo stays up until the new one has loaded.
    _missing = false;
    final old = _stream;
    _stream = stream..addListener(_listener);
    old?.removeListener(_listener);
  }

  double _pinchStart = 1;

  void _adjust(ScaleUpdateDetails d) {
    final image = _info?.image;
    if (image == null) return;
    final natural = Size(image.width.toDouble(), image.height.toDouble());
    widget.onAdjust?.call((design) {
      final geometry = StampGeometry.of(design);
      final (window, unit) = widget.photoOnly
          ? (Offset.zero & context.size!, 1.0)
          : (geometry.photo, geometry.size.width / widget.width);
      final zoomed = design.copyWith(photoScale: (_pinchStart * d.scale).clamp(1.0, 4.0));
      return zoomed.copyWith(photoOffset: panPhoto(zoomed, window, natural, d.focalPointDelta * unit));
    });
  }

  @override
  void dispose() {
    _stream?.removeListener(_listener);
    _info?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final geometry = StampGeometry.of(widget.design);
    _resolve(geometry);
    if (widget.photoOnly) {
      if (_missing) return const _MissingPhoto(text: false);
      return _adjustable(CustomPaint(size: Size.infinite, painter: StampPhotoPainter(widget.design, _info?.image)));
    }
    final scale = widget.width / geometry.size.width;
    final stamp = RepaintBoundary(
      child: CustomPaint(
        size: Size(widget.width, widget.width * geometry.size.height / geometry.size.width),
        painter: StampPainter(
          design: widget.design,
          number: widget.number,
          photo: _info?.image,
          shadows: widget.shadows,
        ),
        child: _missing
            ? Align(
                alignment: Alignment.topLeft,
                child: Padding(
                  padding: EdgeInsets.only(left: geometry.photo.left * scale, top: geometry.photo.top * scale),
                  child: SizedBox.fromSize(size: geometry.photo.size * scale, child: const _MissingPhoto()),
                ),
              )
            : null,
      ),
    );
    return _adjustable(stamp);
  }

  Widget _adjustable(Widget child) {
    if (widget.onAdjust == null) return child;
    return RawGestureDetector(
      behavior: HitTestBehavior.opaque,
      gestures: {
        _PhotoScale: GestureRecognizerFactoryWithHandlers<_PhotoScale>(
          () => _PhotoScale(eager: widget.adjustFirst),
          (g) => g
            ..onStart = ((_) => _pinchStart = widget.design.photoScale)
            ..onUpdate = _adjust
            ..onEnd = ((_) => widget.onAdjustEnd?.call()),
        ),
      },
      child: child,
    );
  }
}

/// Stands in for a photo that cannot be read any more.
class _MissingPhoto extends StatelessWidget {
  const _MissingPhoto({this.text = true});

  final bool text;

  @override
  Widget build(BuildContext context) {
    final color = context.pm.onSurfaceVariant;
    return Padding(
      padding: EdgeInsets.all(text ? 16 : 2),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Column(spacing: 6, children: [
          Icon(Symbols.broken_image, size: 24, color: color),
          if (text) Text(context.l10n.imageUnavailable, style: PmText.labelSm.copyWith(color: color)),
        ]),
      ),
    );
  }
}

/// When eager, takes every touch at once, so the page around does not scroll.
class _PhotoScale extends ScaleGestureRecognizer {
  _PhotoScale({required this.eager});

  final bool eager;

  @override
  void addAllowedPointer(PointerDownEvent event) {
    super.addAllowedPointer(event);
    if (eager) resolve(GestureDisposition.accepted);
  }
}
