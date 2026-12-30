import 'dart:ui';

import 'package:flutter/foundation.dart';

enum StampShape { portrait, landscape, square, circle }

enum StampSize { small, medium, large }

enum PhotoFraming { fill, fit }

enum FrameStyle { classic, minimal, double, ornate }

enum EdgeStyle { classicPerf, finePerf, scalloped, straight }

enum CaptionFont { serif, sans, italic }

enum StampLayout { classic, full, editorial }

/// Layers the user can hide. The paper itself is always shown.
enum StampLayer { postmark, title, frame, photo }

/// Percentages, as in the mockups: 100 is unchanged, except [warmth] where 0 is.
@immutable
class PhotoAdjustments {
  const PhotoAdjustments({this.brightness = 100, this.contrast = 100, this.saturation = 100, this.warmth = 0});

  final int brightness, contrast, saturation, warmth;

  PhotoAdjustments copyWith({int? brightness, int? contrast, int? saturation, int? warmth}) => PhotoAdjustments(
        brightness: brightness ?? this.brightness,
        contrast: contrast ?? this.contrast,
        saturation: saturation ?? this.saturation,
        warmth: warmth ?? this.warmth,
      );

  @override
  bool operator ==(Object other) =>
      other is PhotoAdjustments &&
      other.brightness == brightness &&
      other.contrast == contrast &&
      other.saturation == saturation &&
      other.warmth == warmth;

  @override
  int get hashCode => Object.hash(brightness, contrast, saturation, warmth);

  @override
  String toString() => 'PhotoAdjustments($brightness, $contrast, $saturation, $warmth)';
}

/// A colour cast over the photo: each channel is multiplied by its gain, then
/// its offset (0–255) is added.
@immutable
class PhotoTint {
  const PhotoTint({this.gain = (1, 1, 1), this.offset = (0, 0, 0)});

  static const none = PhotoTint();

  final (double r, double g, double b) gain, offset;

  @override
  bool operator ==(Object other) => other is PhotoTint && other.gain == gain && other.offset == offset;

  @override
  int get hashCode => Object.hash(gain, offset);

  @override
  String toString() => 'PhotoTint($gain, $offset)';
}

/// The ready-made filters. The first five are the mockup's.
enum PhotoEffect {
  natural(PhotoAdjustments()),
  warm(PhotoAdjustments(brightness: 104, contrast: 105, saturation: 112, warmth: 18)),
  vintage(PhotoAdjustments(brightness: 98, contrast: 92, saturation: 85, warmth: 32)),
  matte(PhotoAdjustments(brightness: 105, contrast: 88, saturation: 92, warmth: 6)),
  bw(PhotoAdjustments(brightness: 102, contrast: 115, saturation: 0), premium: true),
  vivid(PhotoAdjustments(brightness: 102, contrast: 114, saturation: 142)),
  cinema(
    PhotoAdjustments(brightness: 98, contrast: 108, saturation: 105),
    tint: PhotoTint(gain: (1.10, 1, .86), offset: (-14, 2, 24)),
    premium: true,
  ),
  coolMist(
    PhotoAdjustments(brightness: 106, contrast: 88, saturation: 78),
    tint: PhotoTint(gain: (.93, 1, 1.08), offset: (0, 4, 14)),
  ),
  rose(
    PhotoAdjustments(brightness: 103, contrast: 94, saturation: 94),
    tint: PhotoTint(gain: (1.02, .95, .98), offset: (9, 2, 6)),
  ),
  sepia(
    PhotoAdjustments(brightness: 98, contrast: 98, saturation: 0),
    tint: PhotoTint(gain: (1.03, .94, .80), offset: (10, 4, 0)),
    premium: true,
  ),
  dusk(
    PhotoAdjustments(brightness: 94, contrast: 104, saturation: 98),
    tint: PhotoTint(gain: (1, .92, 1), offset: (4, 0, 18)),
    premium: true,
  );

  const PhotoEffect(this.adjustments, {this.tint = PhotoTint.none, this.premium = false});

  final PhotoAdjustments adjustments;
  final PhotoTint tint;
  final bool premium;
}

@immutable
class CustomSize {
  const CustomSize(this.widthMm, this.heightMm);

  final double widthMm, heightMm;

  @override
  bool operator ==(Object other) =>
      other is CustomSize && other.widthMm == widthMm && other.heightMm == heightMm;

  @override
  int get hashCode => Object.hash(widthMm, heightMm);
}

/// Everything needed to draw a stamp, except the photo's pixels and the
/// stamp's number.
@immutable
class StampDesign {
  const StampDesign({
    this.templateId = 'sunday-memories',
    this.shape = StampShape.portrait,
    this.size = StampSize.medium,
    this.customSize,
    this.framing = PhotoFraming.fill,
    this.photoHash,
    this.quarterTurns = 0,
    this.flipH = false,
    this.flipV = false,
    this.photoScale = 1,
    this.photoOffset = Offset.zero,
    this.adjustments = const PhotoAdjustments(),
    this.tint = PhotoTint.none,
    this.frame = FrameStyle.classic,
    this.edge = EdgeStyle.classicPerf,
    this.paper = const Color(0xFFFFFFFF),
    this.rule = const Color(0xCCF5C3A8),
    this.dot = const Color(0xFFE98270),
    this.captionFont = CaptionFont.serif,
    this.layout = StampLayout.classic,
    this.topLeft = 'POSTAGE',
    this.topRight,
    this.caption = '',
    this.dateMark = '',
    this.showPostmark = true,
    this.showBadge = false,
    this.showBotanical = false,
    this.badgeText = '',
    this.hiddenLayers = const {},
  });

  /// Reads saved JSON. A missing, unknown or malformed value becomes the
  /// default, so a stamp from another app version still opens.
  factory StampDesign.fromJson(Map<String, dynamic> json) {
    const d = StampDesign();
    T read<T>(String key, T fallback) => json[key] is T ? json[key] as T : fallback;
    double number(String key, double fallback) => (json[key] is num ? json[key] as num : fallback).toDouble();
    T pick<T extends Enum>(List<T> values, String key, T fallback) =>
        values.where((v) => v.name == json[key]).firstOrNull ?? fallback;
    List<num>? numbers(String key, int length) {
      final list = json[key];
      return list is List && list.length == length && list.every((v) => v is num) ? list.cast<num>() : null;
    }

    Color color(String key, Color fallback) => json[key] is int ? Color(json[key] as int) : fallback;

    final custom = numbers('customSize', 2);
    final offset = numbers('photoOffset', 2);
    final adjust = numbers('adjustments', 4);
    final tint = numbers('tint', 6)?.map((v) => v.toDouble()).toList();
    final hidden = json['hiddenLayers'];
    return StampDesign(
      templateId: read('templateId', d.templateId),
      shape: pick(StampShape.values, 'shape', d.shape),
      size: pick(StampSize.values, 'size', d.size),
      customSize: custom == null ? null : CustomSize(custom[0].toDouble(), custom[1].toDouble()),
      framing: pick(PhotoFraming.values, 'framing', d.framing),
      photoHash: read<String?>('photoHash', null),
      quarterTurns: read('quarterTurns', d.quarterTurns) % 4,
      flipH: read('flipH', d.flipH),
      flipV: read('flipV', d.flipV),
      photoScale: number('photoScale', d.photoScale),
      photoOffset: offset == null ? d.photoOffset : Offset(offset[0].toDouble(), offset[1].toDouble()),
      adjustments: adjust == null
          ? d.adjustments
          : PhotoAdjustments(
              brightness: adjust[0].round(),
              contrast: adjust[1].round(),
              saturation: adjust[2].round(),
              warmth: adjust[3].round(),
            ),
      tint: tint == null
          ? d.tint
          : PhotoTint(gain: (tint[0], tint[1], tint[2]), offset: (tint[3], tint[4], tint[5])),
      frame: pick(FrameStyle.values, 'frame', d.frame),
      edge: pick(EdgeStyle.values, 'edge', d.edge),
      paper: color('paper', d.paper),
      rule: color('rule', d.rule),
      dot: color('dot', d.dot),
      captionFont: pick(CaptionFont.values, 'captionFont', d.captionFont),
      layout: pick(StampLayout.values, 'layout', d.layout),
      topLeft: read('topLeft', d.topLeft),
      topRight: read<String?>('topRight', null),
      caption: read('caption', d.caption),
      dateMark: read('dateMark', d.dateMark),
      showPostmark: read('showPostmark', d.showPostmark),
      showBadge: read('showBadge', d.showBadge),
      showBotanical: read('showBotanical', d.showBotanical),
      badgeText: read('badgeText', d.badgeText),
      hiddenLayers: hidden is List
          ? {
              for (final layer in StampLayer.values)
                if (hidden.contains(layer.name)) layer,
            }
          : d.hiddenLayers,
    );
  }

  final String templateId;
  final StampShape shape;
  final StampSize size;

  /// Overrides [size]. Premium.
  final CustomSize? customSize;
  final PhotoFraming framing;

  /// The user's photo; null shows the template's sample.
  final String? photoHash;
  final int quarterTurns;
  final bool flipH, flipV;

  /// Zoom inside the photo window, 1–4.
  final double photoScale;

  /// Position inside the window: −1…1 of the spare room on each axis.
  final Offset photoOffset;
  final PhotoAdjustments adjustments;
  final PhotoTint tint;
  final FrameStyle frame;
  final EdgeStyle edge;
  final Color paper, rule, dot;
  final CaptionFont captionFont;
  final StampLayout layout;
  final String topLeft;

  /// Null shows the stamp's own number.
  final String? topRight;
  final String caption, dateMark;
  final bool showPostmark, showBadge, showBotanical;
  final String badgeText;
  final Set<StampLayer> hiddenLayers;

  bool shows(StampLayer layer) => !hiddenLayers.contains(layer);

  ({double w, double h}) get sizeMm {
    if (customSize case final custom?) return (w: custom.widthMm, h: custom.heightMm);
    final (double w, double h) = switch (size) {
      StampSize.small => (28, 36),
      StampSize.medium => (36, 48),
      StampSize.large => (46, 60),
    };
    return switch (shape) {
      StampShape.portrait => (w: w, h: h),
      StampShape.landscape => (w: h, h: w),
      StampShape.square || StampShape.circle => (w: w, h: w),
    };
  }

  /// Width ÷ height of the photo window.
  double get photoAspect {
    if (customSize case final custom?) return custom.widthMm / custom.heightMm;
    return switch (shape) {
      StampShape.portrait => 3 / 4,
      StampShape.landscape => 4 / 3,
      StampShape.square || StampShape.circle => 1,
    };
  }

  /// Mirrors the photo as seen on screen. Flips are stored before turning, so
  /// a photo on its side needs the other one.
  StampDesign flipped({required bool horizontal}) =>
      horizontal == quarterTurns.isEven ? copyWith(flipH: !flipH) : copyWith(flipV: !flipV);

  /// The seal can be off in Elements or hidden in Layers; this settles both.
  StampDesign withPostmark(bool shown) => copyWith(
        showPostmark: shown,
        hiddenLayers: hiddenLayers.difference({StampLayer.postmark}),
      );

  StampDesign toggled(StampLayer layer) {
    if (layer == StampLayer.postmark) return withPostmark(!(showPostmark && shows(layer)));
    return copyWith(
      hiddenLayers: shows(layer) ? {...hiddenLayers, layer} : hiddenLayers.difference({layer}),
    );
  }

  /// The filter in use: null once a slider was moved.
  PhotoEffect? get effect =>
      PhotoEffect.values.where((e) => e.adjustments == adjustments && e.tint == tint).firstOrNull;

  /// Replaces the filter and slider values there were.
  StampDesign withEffect(PhotoEffect effect) => copyWith(adjustments: effect.adjustments, tint: effect.tint);

  StampDesign withoutPhotoEdits() => copyWith(
        quarterTurns: 0,
        flipH: false,
        flipV: false,
        photoScale: 1,
        photoOffset: Offset.zero,
        adjustments: const PhotoAdjustments(),
        tint: PhotoTint.none,
      );

  /// Takes another template's look and wording, keeping the photo, its edits,
  /// the shape and the size.
  StampDesign withStyleOf(StampDesign template) => template.copyWith(
        shape: shape,
        size: size,
        customSize: () => customSize,
        framing: framing,
        photoHash: () => photoHash,
        quarterTurns: quarterTurns,
        flipH: flipH,
        flipV: flipV,
        photoScale: photoScale,
        photoOffset: photoOffset,
        adjustments: adjustments,
        tint: tint,
      );

  /// Nullable fields take a function, so they can be set back to null.
  StampDesign copyWith({
    String? templateId,
    StampShape? shape,
    StampSize? size,
    CustomSize? Function()? customSize,
    PhotoFraming? framing,
    String? Function()? photoHash,
    int? quarterTurns,
    bool? flipH,
    bool? flipV,
    double? photoScale,
    Offset? photoOffset,
    PhotoAdjustments? adjustments,
    PhotoTint? tint,
    FrameStyle? frame,
    EdgeStyle? edge,
    Color? paper,
    Color? rule,
    Color? dot,
    CaptionFont? captionFont,
    StampLayout? layout,
    String? topLeft,
    String? Function()? topRight,
    String? caption,
    String? dateMark,
    bool? showPostmark,
    bool? showBadge,
    bool? showBotanical,
    String? badgeText,
    Set<StampLayer>? hiddenLayers,
  }) =>
      StampDesign(
        templateId: templateId ?? this.templateId,
        shape: shape ?? this.shape,
        size: size ?? this.size,
        customSize: customSize == null ? this.customSize : customSize(),
        framing: framing ?? this.framing,
        photoHash: photoHash == null ? this.photoHash : photoHash(),
        quarterTurns: quarterTurns ?? this.quarterTurns,
        flipH: flipH ?? this.flipH,
        flipV: flipV ?? this.flipV,
        photoScale: photoScale ?? this.photoScale,
        photoOffset: photoOffset ?? this.photoOffset,
        adjustments: adjustments ?? this.adjustments,
        tint: tint ?? this.tint,
        frame: frame ?? this.frame,
        edge: edge ?? this.edge,
        paper: paper ?? this.paper,
        rule: rule ?? this.rule,
        dot: dot ?? this.dot,
        captionFont: captionFont ?? this.captionFont,
        layout: layout ?? this.layout,
        topLeft: topLeft ?? this.topLeft,
        topRight: topRight == null ? this.topRight : topRight(),
        caption: caption ?? this.caption,
        dateMark: dateMark ?? this.dateMark,
        showPostmark: showPostmark ?? this.showPostmark,
        showBadge: showBadge ?? this.showBadge,
        showBotanical: showBotanical ?? this.showBotanical,
        badgeText: badgeText ?? this.badgeText,
        hiddenLayers: hiddenLayers ?? this.hiddenLayers,
      );

  Map<String, dynamic> toJson() => {
        'templateId': templateId,
        'shape': shape.name,
        'size': size.name,
        'customSize': customSize == null ? null : [customSize!.widthMm, customSize!.heightMm],
        'framing': framing.name,
        'photoHash': photoHash,
        'quarterTurns': quarterTurns,
        'flipH': flipH,
        'flipV': flipV,
        'photoScale': photoScale,
        'photoOffset': [photoOffset.dx, photoOffset.dy],
        'adjustments': [
          adjustments.brightness,
          adjustments.contrast,
          adjustments.saturation,
          adjustments.warmth,
        ],
        'tint': [tint.gain.$1, tint.gain.$2, tint.gain.$3, tint.offset.$1, tint.offset.$2, tint.offset.$3],
        'frame': frame.name,
        'edge': edge.name,
        'paper': paper.toARGB32(),
        'rule': rule.toARGB32(),
        'dot': dot.toARGB32(),
        'captionFont': captionFont.name,
        'layout': layout.name,
        'topLeft': topLeft,
        'topRight': topRight,
        'caption': caption,
        'dateMark': dateMark,
        'showPostmark': showPostmark,
        'showBadge': showBadge,
        'showBotanical': showBotanical,
        'badgeText': badgeText,
        'hiddenLayers': [
          for (final layer in StampLayer.values)
            if (hiddenLayers.contains(layer)) layer.name,
        ],
      };

  List<Object?> get _fields => [
        templateId, shape, size, customSize, framing, photoHash, quarterTurns, flipH, flipV, //
        photoScale, photoOffset, adjustments, tint, frame, edge, paper, rule, dot, captionFont, layout,
        topLeft, topRight, caption, dateMark, showPostmark, showBadge, showBotanical, badgeText,
      ];

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StampDesign && listEquals(other._fields, _fields) && setEquals(other.hiddenLayers, hiddenLayers);

  @override
  int get hashCode => Object.hash(Object.hashAll(_fields), Object.hashAllUnordered(hiddenLayers));
}
