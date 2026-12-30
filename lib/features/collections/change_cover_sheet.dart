import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/theme/pm_colors.dart';
import '../../core/widgets/pm_overlays.dart';
import '../../data/models.dart';
import '../../data/repositories.dart';
import '../../l10n/l10n.dart';
import '../create/pick_photo.dart';
import 'album_cover.dart';

enum CoverChange { gallery, builtIn }

Future<CoverChange?> showChangeCoverSheet(BuildContext context) => showPmSheet<CoverChange>(
      context,
      title: context.l10n.changeCoverTitle,
      gap: 8,
      builder: (context) => Column(spacing: 4, children: [
        PmSheetRow(
          icon: Symbols.photo_library,
          iconColor: context.pm.primary,
          label: context.l10n.coverFromGallery,
          onTap: () => Navigator.pop(context, CoverChange.gallery),
        ),
        PmSheetRow(
          icon: Symbols.auto_awesome,
          label: context.l10n.coverCycle,
          onTap: () => Navigator.pop(context, CoverChange.builtIn),
        ),
      ]),
    );

/// Lets the user change a saved album's cover. False when nothing changed.
Future<bool> changeCover(BuildContext context, WidgetRef ref, CollectionSummary album) async {
  final albums = ref.read(collectionRepositoryProvider);
  final change = await showChangeCoverSheet(context);
  if (change == null) return false;
  if (change == CoverChange.builtIn) {
    await albums.update(nextBuiltInCover(album));
    return true;
  }
  if (!context.mounted) return false;
  final picked = await pickAndImport(context, ref);
  if (picked == null) return false;
  await albums.update(album.collection.copyWith(coverPhoto: () => picked.photo));
  return true;
}
