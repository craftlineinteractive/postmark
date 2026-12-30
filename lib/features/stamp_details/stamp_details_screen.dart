import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/format.dart';
import '../../core/theme/pm_colors.dart';
import '../../core/theme/pm_shadows.dart';
import '../../core/theme/pm_text.dart';
import '../../core/theme/pm_theme.dart';
import '../../core/widgets/dot_grid.dart';
import '../../core/widgets/pm_buttons.dart';
import '../../core/widgets/pm_headers.dart';
import '../../core/widgets/pm_menu.dart';
import '../../core/widgets/pm_overlays.dart';
import '../../core/widgets/pm_pressable.dart';
import '../../data/models.dart';
import '../../data/repositories.dart';
import '../../l10n/l10n.dart';
import '../../stamp/stamp_date.dart';
import '../../stamp/stamp_geometry.dart';
import '../../stamp/stamp_view.dart';
import '../collections/album_cover.dart';
import '../collections/collection_tiles.dart';
import '../share/share_stamp.dart';
import 'stamp_actions.dart';

/// One saved stamp with everything that can be done with it.
class StampDetailsScreen extends ConsumerWidget {
  const StampDetailsScreen(this.id, {super.key});

  final String id;

  static void _back(BuildContext context) => context.canPop() ? context.pop() : context.go('/collections');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.pm;
    final l = context.l10n;
    final stamp = ref.watch(stampProvider(id)).value;
    if (stamp == null) {
      return Scaffold(
        backgroundColor: c.surface,
        body: Column(children: [PmBackHeader(onBack: () => _back(context))]),
      );
    }
    final stamps = ref.read(stampRepositoryProvider);

    Future<String?> rename() async {
      final name = await showPmTextDialog(context, title: l.renameStamp, initial: stamp.name);
      if (name == null || name.isEmpty) return null;
      await stamps.update(stamp.copyWith(name: name));
      return l.renamedTo(name);
    }

    Future<String?> delete() async {
      final sure = await showPmConfirm(
        context,
        title: l.deleteStampTitle,
        body: l.removeStampBody,
        confirm: l.delete,
      );
      if (!sure) return null;
      await stamps.delete(stamp.id);
      if (context.mounted) _back(context);
      return l.stampDeleted;
    }

    Future<String?> favourite() async {
      await stamps.update(stamp.copyWith(favourite: !stamp.favourite));
      return stamp.favourite ? l.removedFromFavourites : l.stampAddedToFavourites;
    }

    return Scaffold(
      backgroundColor: c.surface,
      body: Column(children: [
        PmBackHeader(onBack: () => _back(context), actions: [
          PmIconButton(
            icon: Symbols.favorite,
            label: l.toggleFavourite,
            filled: stamp.favourite,
            color: stamp.favourite ? c.primary : c.onSurface,
            onTap: () => toastResult(context, favourite),
          ),
          const SizedBox(width: 4),
          PmMenuAnchor(
            width: 192,
            button: (toggle) =>
                PmIconButton(icon: Symbols.more_vert, label: l.moreOptionsMenu, onTap: toggle),
            items: (close) {
              VoidCallback run(Future<String?> Function() change) => () {
                    close();
                    toastResult(context, change);
                  };
              return [
                PmMenuItem(icon: Symbols.edit, label: l.rename, onTap: run(rename)),
                PmMenuItem(
                  icon: Symbols.drive_file_move,
                  label: l.moveToCollectionMenu,
                  onTap: run(() => moveStamp(context, ref, stamp)),
                ),
                PmMenuItem(
                  icon: Symbols.content_copy,
                  label: l.duplicate,
                  onTap: run(() => duplicateStamp(context, ref, stamp)),
                ),
                const PmMenuDivider(),
                PmMenuItem(icon: Symbols.delete, label: l.delete, danger: true, onTap: run(delete)),
              ];
            },
          ),
        ]),
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) => SingleChildScrollView(
              padding: EdgeInsetsDirectional.fromSTEB(20, 16, 20, MediaQuery.paddingOf(context).bottom + 12),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: max(0, constraints.maxHeight - MediaQuery.paddingOf(context).bottom - 28),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: 16,
                  children: [
                    DotGrid(
                      step: 16,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                        child: Center(
                          child: PmPressable(
                            onTap: () => _openFullScreen(context, stamp),
                            scale: .99,
                            label: l.openFullScreen,
                            child: _Art(stamp, unitScale: 224 / 208, maxWidth: constraints.maxWidth - 72, maxHeight: 348),
                          ),
                        ),
                      ),
                    ),
                    _About(stamp),
                    _Actions(stamp),
                  ],
                ),
              ),
            ),
          ),
        ),
      ]),
    );
  }

  void _openFullScreen(BuildContext context, Stamp stamp) => showGeneralDialog<void>(
        context: context,
        barrierColor: context.pm.surface,
        transitionDuration: const Duration(milliseconds: 160),
        transitionBuilder: (_, animation, _, child) => FadeTransition(opacity: animation, child: child),
        pageBuilder: (_, _, _) => _FullScreen(stamp),
      );
}

/// The stamp at [unitScale] of its own size, or smaller where it must fit.
class _Art extends StatelessWidget {
  const _Art(this.stamp, {required this.unitScale, required this.maxWidth, required this.maxHeight});

  final Stamp stamp;
  final double unitScale, maxWidth, maxHeight;

  @override
  Widget build(BuildContext context) {
    final size = StampGeometry.of(stamp.design).size;
    final scale = [unitScale, maxWidth / size.width, maxHeight / size.height].reduce(min);
    return StampView(
      design: stamp.design.dated(stamp.date, context.l10n),
      number: stamp.number,
      width: size.width * scale,
      shadows: [
        cssShadow(18 / scale, 34 / scale, .16, spread: -10 / scale),
        cssShadow(4 / scale, 12 / scale, .08, spread: -2 / scale),
      ],
    );
  }
}

class _About extends ConsumerWidget {
  const _About(this.stamp);

  final Stamp stamp;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.pm;
    final album = stamp.collectionId == null ? null : ref.watch(albumProvider(stamp.collectionId!)).value;
    final date = formatLongDate(context.l10n, stamp.date);
    return Column(spacing: 8, children: [
      Column(spacing: 2, children: [
        Semantics(
          header: true,
          child: Text(
            stamp.name,
            textAlign: TextAlign.center,
            style: PmText.displayLgMobile.copyWith(color: c.onSurface),
          ),
        ),
        Text(
          stamp.location.isEmpty ? date : context.l10n.dateAndPlace(date, stamp.location),
          textAlign: TextAlign.center,
          style: PmText.labelSm.copyWith(
            color: c.onSurfaceVariant,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
      ]),
      PmPressable(
        onTap: () {
          final router = GoRouter.of(context)..go('/collections');
          router.push('/collections/${stamp.collectionId ?? 'unsorted'}');
        },
        scale: .95,
        child: Container(
          padding: EdgeInsetsDirectional.fromSTEB(album == null ? 10 : 6, 4, 10, 4),
          decoration: BoxDecoration(
            color: c.surfaceLow,
            border: Border.all(color: c.outlineVariant),
            borderRadius: BorderRadius.circular(PmRadius.full),
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 24),
            child: Row(mainAxisSize: MainAxisSize.min, spacing: 8, children: [
              if (album != null) ClipOval(child: SizedBox.square(dimension: 24, child: albumFront(album))),
              Flexible(
                child: Text(
                  album?.collection.name ?? (stamp.collectionId == null ? context.l10n.unsorted : ''),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: PmText.labelSm.copyWith(color: c.onSurface),
                ),
              ),
              Icon(Symbols.chevron_right, size: 16, color: c.onSurfaceVariant),
            ]),
          ),
        ),
      ),
    ]);
  }
}

class _Actions extends ConsumerWidget {
  const _Actions(this.stamp);

  final Stamp stamp;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.pm;
    final l = context.l10n;
    Widget action(IconData icon, String label, VoidCallback onTap, {bool primary = false}) => Expanded(
          child: PmPressable(
            onTap: onTap,
            scale: .95,
            child: Container(
              height: 44,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              decoration: BoxDecoration(
                color: primary ? c.primary : c.surfaceLow,
                border: primary ? null : Border.all(color: c.outlineVariant),
                borderRadius: BorderRadius.circular(PmRadius.xl),
              ),
              child: Row(mainAxisAlignment: MainAxisAlignment.center, spacing: 6, children: [
                Icon(icon, size: 18, color: primary ? c.onPrimary : c.onSurfaceVariant),
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: PmText.labelSm.copyWith(color: primary ? c.onPrimary : c.onSurface),
                  ),
                ),
              ]),
            ),
          ),
        );
    final picture = (design: stamp.design.dated(stamp.date, l), number: stamp.number, name: stamp.name);
    return Row(spacing: 8, children: [
      action(Symbols.edit, l.edit, () => editStamp(context, ref, stamp), primary: true),
      action(Symbols.share, l.share, () => shareStamp(context, ref, picture)),
      action(Symbols.download, l.save, () => saveStampImage(context, ref, picture)),
    ]);
  }
}

class _FullScreen extends StatefulWidget {
  const _FullScreen(this.stamp);

  final Stamp stamp;

  @override
  State<_FullScreen> createState() => _FullScreenState();
}

class _FullScreenState extends State<_FullScreen> {
  bool _zoomed = false;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    final screen = MediaQuery.sizeOf(context);
    return Material(
      color: c.surface,
      child: Stack(alignment: Alignment.center, children: [
        AnimatedScale(
          scale: _zoomed ? 1.35 : 1,
          duration: const Duration(milliseconds: 200),
          child: PmPressable(
            onTap: () => setState(() => _zoomed = !_zoomed),
            scale: 1,
            label: l.zoomStamp,
            child: _Art(
              widget.stamp,
              unitScale: 288 / 208,
              maxWidth: screen.width - 48,
              maxHeight: screen.height - 160,
            ),
          ),
        ),
        PositionedDirectional(
          top: 16 + MediaQuery.viewPaddingOf(context).top,
          end: 20,
          child: PmPressable(
            onTap: () => Navigator.pop(context),
            label: l.closeFullScreen,
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: c.surfaceLow,
                border: Border.all(color: c.outlineVariant),
                shape: BoxShape.circle,
              ),
              child: Icon(Symbols.close, size: 20, color: c.onSurface),
            ),
          ),
        ),
      ]),
    );
  }
}
