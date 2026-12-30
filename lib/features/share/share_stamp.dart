import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/theme/pm_colors.dart';
import '../../core/widgets/pm_menu.dart';
import '../../core/widgets/pm_overlays.dart';
import '../../data/instagram_share.dart';
import '../../data/settings_store.dart';
import '../../data/share_service.dart';
import '../../l10n/l10n.dart';
import '../../premium/premium_controller.dart';
import '../../stamp/stamp_design.dart';
import '../../stamp/stamp_exporter.dart';

/// What is sent: a saved stamp or a template with its sample photo.
typedef Shareable = ({StampDesign design, int number, String name});

enum _Way { story, post, more, removeLabel }

/// Asks how to share, then makes the picture and sends it.
Future<void> shareStamp(BuildContext context, WidgetRef ref, Shareable stamp) async {
  final instagram = ref.read(instagramShareProvider);
  final installed = await instagram.isInstalled();
  if (!context.mounted) return;
  final way = await showPmSheet<_Way>(
    context,
    title: context.l10n.shareStamp,
    builder: (_) => _Ways(instagram: installed),
  );
  if (way == null || !context.mounted) return;
  switch (way) {
    case _Way.removeLabel:
      await context.push('/premium');
      if (context.mounted) await shareStamp(context, ref, stamp);
    case _Way.story:
      await _send(context, ref, stamp, _orAnyApp(instagram.shareStory), card: ShareCard.story);
    case _Way.post:
      await _send(context, ref, stamp, _orAnyApp(instagram.sharePost), card: ShareCard.post);
    case _Way.more:
      await _send(context, ref, stamp, (service, image) => service.share(image));
  }
}

/// Opens the phone's share sheet if Instagram does not take the picture.
Future<void> Function(ShareService, File) _orAnyApp(Future<void> Function(File image) open) =>
    (service, image) async {
      try {
        await open(image);
      } on PlatformException {
        await service.share(image);
      }
    };

/// Puts the stamp's picture in the phone's gallery.
Future<void> saveStampImage(BuildContext context, WidgetRef ref, Shareable stamp) async {
  final done = context.l10n.savedToGallery;
  await _send(context, ref, stamp, (service, image) => service.save(image), done: done);
}

bool _busy = false;

Future<void> _send(
  BuildContext context,
  WidgetRef ref,
  Shareable stamp,
  Future<void> Function(ShareService service, File image) send, {
  String? done,
  ShareCard? card,
}) async {
  // A second tap while the picture is being made.
  if (_busy) return;
  _busy = true;
  final l = context.l10n;
  final premium = ref.read(isPremiumProvider);
  final format = card == null ? ref.read(settingsProvider).exportFormat : ExportFormat.jpeg;
  final exporter = ref.read(stampExporterProvider);
  final service = ref.read(shareServiceProvider);
  final label = premium ? null : StampLabel(l.madeWithPostmark, Directionality.of(context));
  void tell(String message) {
    if (context.mounted) showPmToast(context, message);
  }

  tell(l.preparingImage);
  try {
    final image = card == null
        ? await exporter.render(stamp.design, number: stamp.number, format: format, hiRes: premium, label: label)
        : await exporter.renderCard(stamp.design, number: stamp.number, card: card, label: label);
    await send(service, await service.write(image, imageFileName(stamp.name, format)));
    if (done != null) tell(done);
  } on StampPhotoMissing {
    tell(l.imageUnavailable);
  } on GalleryException catch (e) {
    tell(switch (e.problem) {
      GalleryProblem.refused => l.galleryRefused,
      GalleryProblem.full => l.noRoomForStamp,
      GalleryProblem.failed => l.imageNotMade,
    });
  } on FileSystemException {
    tell(l.noRoomForStamp);
  } catch (e) {
    debugPrint('share: $e');
    tell(l.imageNotMade);
  } finally {
    _busy = false;
  }
}

class _Ways extends ConsumerWidget {
  const _Ways({required this.instagram});

  /// Whether Instagram is on this phone.
  final bool instagram;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    Widget row(_Way way, IconData icon, String label, {Color? color}) => PmSheetRow(
          icon: icon,
          iconColor: color,
          label: label,
          onTap: () => Navigator.pop(context, way),
        );
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 4, children: [
      if (instagram) ...[
        if (ref.watch(metaAppIdProvider).isNotEmpty) row(_Way.story, Symbols.amp_stories, l.instagramStory),
        row(_Way.post, Symbols.photo_camera, l.instagramPost),
      ],
      row(_Way.more, Symbols.share, l.moreApps),
      if (!ref.watch(isPremiumProvider)) ...[
        const PmMenuDivider(),
        row(_Way.removeLabel, Symbols.workspace_premium, l.removeLabel, color: context.pm.primary),
      ],
    ]);
  }
}
