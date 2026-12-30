import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/theme/pm_colors.dart';
import '../../core/theme/pm_text.dart';
import '../../core/theme/pm_theme.dart';
import '../../core/widgets/pm_menu.dart';
import '../../core/widgets/pm_overlays.dart';
import '../../core/widgets/pm_pressable.dart';
import '../../data/models.dart';
import '../../data/repositories.dart';
import '../../l10n/l10n.dart';
import '../../premium/plans.dart';
import '../collections/album_cover.dart';
import '../create/stamp_draft.dart';
import '../create/start_stamp.dart';

Future<void> editStamp(BuildContext context, WidgetRef ref, Stamp stamp) async {
  final draft = ref.read(stampDraftProvider.notifier);
  if (!await mayStartStamp(context, ref, editing: stamp) || !context.mounted) return;
  draft.open(stamp);
  unawaited(context.push('/create/editor'));
}

Future<String> duplicateStamp(BuildContext context, WidgetRef ref, Stamp stamp) async {
  final l = context.l10n;
  await ref.read(stampRepositoryProvider).duplicate(stamp.id, name: l.copyName(stamp.name));
  return l.duplicated(stamp.name);
}

/// Asks for an album and moves the stamp there. Null when cancelled.
Future<String?> moveStamp(BuildContext context, WidgetRef ref, Stamp stamp) async {
  final l = context.l10n;
  final stamps = ref.read(stampRepositoryProvider);
  final target = await showPmSheet<({String? id, String name})>(
    context,
    title: l.moveToCollection,
    builder: (_) => _MoveList(current: stamp.collectionId),
  );
  if (target == null) return null;
  await stamps.move(stamp.id, target.id);
  return l.movedTo(target.name);
}

class _MoveList extends ConsumerWidget {
  const _MoveList({required this.current});

  final String? current;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.pm;
    final l = context.l10n;
    Widget row(String? id, String name, Widget picture) => PmPressable(
          onTap: () => Navigator.pop(context, (id: id, name: name)),
          scale: 1,
          selected: id == current,
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: c.surfaceLow,
              border: Border.all(color: c.outlineVariant),
              borderRadius: BorderRadius.circular(PmRadius.md),
            ),
            child: Row(spacing: 12, children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(PmRadius.sm),
                child: SizedBox.square(dimension: 36, child: ColoredBox(color: c.surfaceContainer, child: picture)),
              ),
              Expanded(child: Text(name, style: PmText.bodyMd.copyWith(color: c.onSurface))),
            ]),
          ),
        );
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 6, children: [
      for (final album in ref.watch(recentAlbumsProvider).value ?? const <CollectionSummary>[])
        row(album.collection.id, album.collection.name, albumFront(album)),
      row(null, l.unsorted, Icon(Symbols.folder_open, size: 18, color: c.onSurfaceVariant)),
    ]);
  }
}

/// The ways to share a stamp. Phase 2 makes the image and sends it.
Future<void> shareStamp(BuildContext context, WidgetRef ref, Stamp stamp) async {
  final l = context.l10n;
  final premium = ref.read(isPremiumProvider);
  final share = await showPmSheet<bool>(
    context,
    title: l.shareStamp,
    builder: (context) {
      final primary = context.pm.primary;
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 4, children: [
        for (final (icon, label) in [
          (Symbols.amp_stories, l.instagramStory),
          (Symbols.photo_camera, l.instagramPost),
          (Symbols.share, l.moreApps),
        ])
          PmSheetRow(icon: icon, label: label, onTap: () => Navigator.pop(context, true)),
        if (!premium) ...[
          const PmMenuDivider(),
          PmSheetRow(
            icon: Symbols.workspace_premium,
            iconColor: primary,
            label: l.removeLabel,
            onTap: () => Navigator.pop(context, false),
          ),
        ],
      ]);
    },
  );
  if (share == null || !context.mounted) return;
  share ? showPmToast(context, l.readyToShare(stamp.name)) : context.push('/premium');
}
