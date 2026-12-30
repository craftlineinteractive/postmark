import 'dart:math';

import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/format.dart';
import '../../core/theme/pm_colors.dart';
import '../../core/theme/pm_shadows.dart';
import '../../core/widgets/pm_pressable.dart';
import '../../data/models.dart';
import '../../l10n/l10n.dart';
import '../../stamp/stamp_date.dart';
import '../../stamp/stamp_geometry.dart';
import '../../stamp/stamp_view.dart';
import '../collections/collection_tiles.dart';

TileText stampText(BuildContext context, Stamp stamp, {bool small = false}) => TileText(
      title: stamp.name,
      subtitle: formatShortDate(context.l10n, stamp.date),
      small: small,
    );

/// A stamp as large as fits, over its name and date.
class StampTile extends StatelessWidget {
  const StampTile(this.stamp, {super.key, required this.onOpen, required this.onOptions, this.small = false});

  final Stamp stamp;
  final VoidCallback onOpen, onOptions;

  /// On the page of a book.
  final bool small;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    return Stack(children: [
      PmPressable(
        onTap: onOpen,
        scale: .98,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, spacing: 6, children: [
          Expanded(
            child: LayoutBuilder(builder: (_, box) {
              final size = StampGeometry.of(stamp.design).size;
              final scale = min(box.maxWidth / size.width, box.maxHeight / size.height);
              return Center(
                child: StampView(
                  design: stamp.design.dated(stamp.date, context.l10n),
                  number: stamp.number,
                  width: size.width * scale,
                  shadows: [
                    cssShadow(8 / scale, 18 / scale, .14, spread: -6 / scale),
                    cssShadow(2 / scale, 5 / scale, .06, spread: -1 / scale),
                  ],
                ),
              );
            }),
          ),
          Padding(padding: const EdgeInsets.symmetric(horizontal: 2), child: stampText(context, stamp, small: small)),
        ]),
      ),
      PositionedDirectional(
        top: small ? 0 : 11,
        end: small ? 0 : 11,
        child: PmPressable(
          onTap: onOptions,
          scale: .95,
          label: context.l10n.stampOptions(stamp.name),
          child: Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: c.surface.withValues(alpha: .9),
              border: Border.all(color: c.outlineVariant.withValues(alpha: .8)),
              shape: BoxShape.circle,
            ),
            child: Icon(Symbols.more_vert, size: 14, color: c.onSurface),
          ),
        ),
      ),
    ]);
  }
}
