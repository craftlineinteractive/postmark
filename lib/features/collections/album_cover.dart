import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/pm_colors.dart';
import '../../core/theme/pm_shadows.dart';
import '../../data/models.dart';
import '../../data/photo_import.dart';
import '../../l10n/app_localizations.dart';
import '../../stamp/stamp_design.dart';
import '../../stamp/stamp_view.dart';

/// The two photos on a built-in cover, front and back.
({String front, String back}) coverPhotos(CoverStyle style) {
  final (front, back) = switch (style) {
    CoverStyle.classic => ('amalfi_steps', 'cafe_table'),
    CoverStyle.travel => ('mountain_lake', 'coastal_terrace'),
    CoverStyle.minimal => ('pastel_street', 'cafe_table'),
    CoverStyle.floral => ('floral_bouquet', 'eucalyptus'),
    CoverStyle.artistic => ('meadow_trail', 'garden_dinner'),
    CoverStyle.vintage => ('friends_pier', 'coastal_terrace'),
  };
  return (front: 'assets/samples/$front.jpg', back: 'assets/samples/$back.jpg');
}

String coverStyleName(AppLocalizations l, CoverStyle style) => switch (style) {
      CoverStyle.classic => l.coverClassic,
      CoverStyle.travel => l.coverTravel,
      CoverStyle.minimal => l.coverMinimal,
      CoverStyle.floral => l.coverFloral,
      CoverStyle.artistic => l.coverArtistic,
      CoverStyle.vintage => l.coverVintage,
    };

Color coverStyleColor(PmColors c, CoverStyle style) => switch (style) {
      CoverStyle.classic => c.accentBlush.withValues(alpha: .5),
      CoverStyle.travel => c.accentPeach.withValues(alpha: .3),
      CoverStyle.minimal => c.surfaceContainer,
      CoverStyle.floral => c.accentSage.withValues(alpha: .2),
      CoverStyle.artistic => c.accentButter.withValues(alpha: .25),
      CoverStyle.vintage => c.surfaceHigh,
    };

/// The background of an album card, by [Collection.tint].
Color albumTint(PmColors c, int tint) => switch (tint) {
      1 => c.surfaceContainer,
      2 => c.accentSage.withValues(alpha: .15),
      3 => c.accentButter.withValues(alpha: .2),
      4 => c.accentPeach.withValues(alpha: .2),
      5 => c.surfaceLow,
      _ => c.accentBlush.withValues(alpha: .5),
    };

/// The next built-in cover. An album without its own cover shows its newest
/// stamps, or its style's photos while it is empty; after the last style it
/// returns to that.
Collection nextBuiltInCover(CollectionSummary album) {
  final c = album.collection;
  final builtIn = c.coverPhoto == coverPhotos(c.coverStyle).front;
  final showsStyle = builtIn || (c.coverPhoto == null && album.stampCount == 0);
  final next = showsStyle ? c.coverStyle.index + 1 : 0;
  final style = CoverStyle.values[next % CoverStyle.values.length];
  final keepsStamps = album.stampCount == 0 || next == CoverStyle.values.length;
  return c.copyWith(coverStyle: style, coverPhoto: () => keepsStamps ? null : coverPhotos(style).front);
}

/// The photo in front on an album's cover.
Widget albumFront(CollectionSummary album) {
  final c = album.collection;
  if (c.coverPhoto case final photo?) return CoverPhoto(photo);
  return _stampOr(album.latest.firstOrNull?.design, coverPhotos(c.coverStyle).front);
}

/// The photo behind it.
Widget albumBack(CollectionSummary album) {
  final c = album.collection;
  final builtIn = coverPhotos(c.coverStyle);
  if (c.coverPhoto == builtIn.front) return CoverPhoto(builtIn.back);
  final behind = c.coverPhoto == null ? album.latest.elementAtOrNull(1) : album.latest.firstOrNull;
  return _stampOr(behind?.design, builtIn.back);
}

Widget _stampOr(StampDesign? design, String photo) =>
    design == null ? CoverPhoto(photo) : StampView.photoOnly(design: design);

/// A photo that fills its box.
class CoverPhoto extends ConsumerWidget {
  const CoverPhoto(this.photo, {super.key});

  final String photo;

  /// Covers are at most half a phone wide.
  static const _decodeSide = 900;

  @override
  Widget build(BuildContext context, WidgetRef ref) => Image(
        image: ResizeImage(
          ref.watch(storedImageProvider)(photo),
          width: _decodeSide,
          height: _decodeSide,
          policy: ResizeImagePolicy.fit,
        ),
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        excludeFromSemantics: true,
        errorBuilder: (context, _, _) => ColoredBox(color: context.pm.surfaceContainer),
      );
}

/// A small white print, moved and turned like the ones on album covers.
class MiniPrint extends StatelessWidget {
  const MiniPrint({
    super.key,
    required this.width,
    required this.height,
    required this.child,
    this.offset = Offset.zero,
    this.degrees = 0,
    this.padding = 4,
    this.shadows,
  });

  final double width, height, degrees, padding;
  final Offset offset;
  final List<BoxShadow>? shadows;
  final Widget child;

  static final _shadows = [cssShadow(4, 10, .08), cssShadow(1, 3, .05)];

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    return Transform.translate(
      offset: offset,
      child: Transform.rotate(
        angle: degrees * pi / 180,
        child: Container(
          width: width,
          height: height,
          padding: EdgeInsets.all(padding),
          decoration: BoxDecoration(
            color: c.surface,
            border: Border.all(color: c.outlineVariant),
            boxShadow: shadows ?? _shadows,
          ),
          child: ColoredBox(color: c.surfaceContainer, child: child),
        ),
      ),
    );
  }
}
