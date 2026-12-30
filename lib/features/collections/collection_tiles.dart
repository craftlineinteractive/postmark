import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/theme/pm_colors.dart';
import '../../core/theme/pm_text.dart';
import '../../core/theme/pm_theme.dart';
import '../../core/widgets/pm_buttons.dart';
import '../../core/widgets/pm_overlays.dart';
import '../../core/widgets/pm_pressable.dart';
import '../../l10n/l10n.dart';

/// Runs a change and shows the message it gives, if any, or that it failed.
Future<void> toastResult(BuildContext context, Future<String?> Function() change) async {
  final failed = context.l10n.albumNotSaved;
  String? message;
  try {
    message = await change();
  } catch (_) {
    message = failed;
  }
  if (message != null && context.mounted) showPmToast(context, message);
}

/// Albums or stamps, two in a row with their [TileText] below the picture, or
/// one [TileRow] per line.
class TileSliver extends StatelessWidget {
  const TileSliver({
    super.key,
    required this.count,
    required this.list,
    required this.pictureAspect,
    required this.tile,
    required this.row,
  });

  final int count;
  final bool list;

  /// Height of the picture for a width of 1.
  final double pictureAspect;
  final IndexedWidgetBuilder tile, row;

  @override
  Widget build(BuildContext context) => list
      ? SliverList.separated(
          itemCount: count,
          separatorBuilder: (_, _) => const SizedBox(height: 10),
          itemBuilder: row,
        )
      : SliverLayoutBuilder(builder: (context, constraints) {
          final text = MediaQuery.textScalerOf(context);
          final width = (constraints.crossAxisExtent - 12) / 2;
          final lines = [PmText.titleMd, PmText.labelSm]
              .fold(0.0, (sum, s) => sum + (text.scale(s.fontSize!) * s.height!).ceilToDouble());
          return SliverGrid.builder(
            itemCount: count,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              mainAxisExtent: width * pictureAspect + 6 + lines,
            ),
            itemBuilder: tile,
          );
        });
}

/// The two lines under a picture or beside a thumbnail.
class TileText extends StatelessWidget {
  const TileText({super.key, required this.title, required this.subtitle, this.favourite = false, this.small = false});

  final String title, subtitle;
  final bool favourite, small;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(spacing: 6, children: [
        Flexible(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: (small ? PmText.labelMd.copyWith(letterSpacing: .1) : PmText.titleMd).copyWith(color: c.onSurface),
          ),
        ),
        if (favourite)
          Icon(Symbols.favorite, size: 14, fill: 1, color: c.primary, semanticLabel: context.l10n.favourited),
      ]),
      Text(
        subtitle,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: PmText.labelSm.copyWith(
          color: c.onSurfaceVariant,
          fontFeatures: const [FontFeature.tabularFigures()],
        ),
      ),
    ]);
  }
}

class TileRow extends StatelessWidget {
  const TileRow({
    super.key,
    required this.thumbnail,
    required this.text,
    required this.optionsLabel,
    required this.onOpen,
    required this.onOptions,
  });

  final Widget thumbnail;
  final TileText text;
  final String optionsLabel;
  final VoidCallback onOpen, onOptions;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    return Container(
      decoration: BoxDecoration(
        color: c.surfaceLow,
        border: Border.all(color: c.outlineVariant),
        borderRadius: BorderRadius.circular(PmRadius.md),
      ),
      child: Row(children: [
        Expanded(
          child: PmPressable(
            onTap: onOpen,
            scale: 1,
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(10, 10, 0, 10),
              child: Row(spacing: 12, children: [thumbnail, Expanded(child: text)]),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: PmIconButton(
            icon: Symbols.more_vert,
            label: optionsLabel,
            size: 32,
            iconSize: 18,
            color: c.onSurfaceVariant,
            onTap: onOptions,
          ),
        ),
      ]),
    );
  }
}
