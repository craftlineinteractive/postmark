import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/theme/pm_shadows.dart';
import 'stamp_design.dart';
import 'stamp_geometry.dart';
import 'stamp_painter.dart';
import 'template_catalog.dart';

/// Where a design's photo comes from. Phase 1 has only the bundled samples, so
/// `photoHash` may name one of those.
final imageProviderFor = Provider<ImageProvider Function(StampDesign)>(
  (ref) => (design) => AssetImage(design.photoHash ?? templateById(design.templateId).sampleAsset),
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
  }) : photoOnly = false;

  /// Only the photo, as large as its parent allows.
  const StampView.photoOnly({super.key, required this.design, this.width = 208})
      : number = 0,
        photo = null,
        shadows = const [],
        photoOnly = true;

  final StampDesign design;
  final int number;
  final double width;

  final bool photoOnly;

  /// Overrides the design's own photo.
  final ImageProvider? photo;

  /// In stamp units, so they scale with the stamp.
  final List<BoxShadow> shadows;

  /// The shadow on Photo Review, and the default elsewhere.
  static final softShadow = [cssShadow(12, 26, .18, spread: -10), cssShadow(3, 8, .08, spread: -2)];

  @override
  ConsumerState<StampView> createState() => _StampViewState();
}

class _StampViewState extends ConsumerState<StampView> {
  ImageStream? _stream;
  late final _listener = ImageStreamListener(_onImage, onError: (_, _) {});
  ImageInfo? _info;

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
    final stream = ResizeImage(source, width: bound, height: bound, policy: ResizeImagePolicy.fit)
        .resolve(createLocalImageConfiguration(context));
    if (stream.key == _stream?.key) return;
    // The old photo stays up until the new one has loaded.
    final old = _stream;
    _stream = stream..addListener(_listener);
    old?.removeListener(_listener);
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
      return CustomPaint(size: Size.infinite, painter: StampPhotoPainter(widget.design, _info?.image));
    }
    return RepaintBoundary(
      child: CustomPaint(
        size: Size(widget.width, widget.width * geometry.size.height / geometry.size.width),
        painter: StampPainter(
          design: widget.design,
          number: widget.number,
          photo: _info?.image,
          shadows: widget.shadows,
        ),
      ),
    );
  }
}
