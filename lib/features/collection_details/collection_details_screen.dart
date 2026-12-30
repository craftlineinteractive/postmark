import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/widgets/left_to_right.dart';
import '../../core/theme/pm_colors.dart';
import '../../core/theme/pm_shadows.dart';
import '../../core/theme/pm_text.dart';
import '../../core/theme/pm_theme.dart';
import '../../core/widgets/dashed_border.dart';
import '../../core/widgets/pm_buttons.dart';
import '../../core/widgets/pm_headers.dart';
import '../../core/widgets/pm_menu.dart';
import '../../core/widgets/pm_overlays.dart';
import '../../core/widgets/pm_pressable.dart';
import '../../data/models.dart';
import '../../data/repositories.dart';
import '../../l10n/l10n.dart';
import '../../stamp/stamp_geometry.dart';
import '../../stamp/stamp_view.dart';
import '../collections/album_cover.dart';
import '../collections/change_cover_sheet.dart';
import '../collections/collection_tiles.dart';
import '../create/stamp_draft.dart';
import '../create/start_stamp.dart';
import '../stamp_details/stamp_actions.dart';

enum _StampAction { edit, move, duplicate, remove, delete }

/// The stamps in one album, or the unsorted ones when [id] is null.
class CollectionDetailsScreen extends ConsumerStatefulWidget {
  const CollectionDetailsScreen(this.id, {super.key});

  final String? id;

  @override
  ConsumerState<CollectionDetailsScreen> createState() => _CollectionDetailsScreenState();
}

class _CollectionDetailsScreenState extends ConsumerState<CollectionDetailsScreen> {
  StampSort _sort = StampSort.newest;
  bool _list = false;

  /// Shown until the first result of a new sorting arrives.
  List<Stamp>? _last;

  void _back() => context.canPop() ? context.pop() : context.go('/collections');

  Future<String?> _rename(Collection album) async {
    final l = context.l10n;
    final name = await showPmTextDialog(
      context,
      title: l.renameCollectionTitle,
      initial: album.name,
      maxLength: 32,
    );
    if (name == null || name.isEmpty) return null;
    await ref.read(collectionRepositoryProvider).update(album.copyWith(name: name));
    return l.renamedTo(name);
  }

  Future<String?> _delete(Collection album) async {
    final message = context.l10n.albumDeletedKept;
    await ref.read(collectionRepositoryProvider).delete(album.id);
    if (mounted) _back();
    return message;
  }

  Future<void> _add() async {
    if (!await mayStartStamp(context, ref) || !mounted) return;
    final target = ref.read(targetAlbumProvider.notifier)..set(widget.id);
    await context.push('/create/photo');
    // Backed out without saving.
    target.set(null);
  }

  Future<void> _options(Stamp stamp) async {
    final l = context.l10n;
    final action = await showPmSheet<_StampAction>(
      context,
      title: stamp.name,
      gap: 8,
      builder: (context) {
        void choose(_StampAction action) => Navigator.pop(context, action);
        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 2, children: [
          PmSheetRow(icon: Symbols.edit, label: l.edit, onTap: () => choose(_StampAction.edit)),
          PmSheetRow(
            icon: Symbols.drive_file_move,
            label: l.moveToAnother,
            onTap: () => choose(_StampAction.move),
          ),
          PmSheetRow(icon: Symbols.content_copy, label: l.duplicate, onTap: () => choose(_StampAction.duplicate)),
          if (stamp.collectionId != null)
            PmSheetRow(
              icon: Symbols.folder_off,
              label: l.removeFromCollection,
              onTap: () => choose(_StampAction.remove),
            ),
          const PmMenuDivider(),
          PmSheetRow(
            icon: Symbols.delete,
            color: context.pm.error,
            label: l.deleteStamp,
            onTap: () => choose(_StampAction.delete),
          ),
        ]);
      },
    );
    if (action == null || !mounted) return;
    if (action == _StampAction.edit) return editStamp(context, ref, stamp);
    await toastResult(context, () async {
      final stamps = ref.read(stampRepositoryProvider);
      switch (action) {
        case _StampAction.move:
          return moveStamp(context, ref, stamp);
        case _StampAction.duplicate:
          return duplicateStamp(context, ref, stamp);
        case _StampAction.remove:
          await stamps.move(stamp.id, null);
          return l.removedFromAlbum(stamp.name);
        case _StampAction.delete:
          final sure = await showPmConfirm(
            context,
            title: l.deleteStampTitle,
            body: l.deleteStampBody,
            confirm: l.delete,
          );
          if (!sure) return null;
          await stamps.delete(stamp.id);
          return l.deletedNamed(stamp.name);
        case _StampAction.edit:
          return null;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    final id = widget.id;
    final album = id == null ? null : ref.watch(albumProvider(id)).value;
    final stamps = _last = ref.watch(stampsInProvider((album: id, sort: _sort))).value ?? _last;
    final navBar = MediaQuery.paddingOf(context).bottom;
    // An album that is gone, or still loading, leaves only the way back.
    final ready = stamps != null && (id == null || album != null);
    void open(Stamp stamp) => context.push('/stamps/${stamp.id}');

    return Scaffold(
      backgroundColor: c.surface,
      body: Stack(children: [
        Column(children: [
          PmBackHeader(onBack: _back, actions: [
            if (album != null)
              PmMenuAnchor(
                width: 192,
                button: (toggle) =>
                    PmIconButton(icon: Symbols.more_vert, label: l.collectionMenu, onTap: toggle),
                items: (close) {
                  VoidCallback run(Future<String?> Function() change) => () {
                        close();
                        toastResult(context, change);
                      };
                  return [
                    PmMenuItem(icon: Symbols.tune, label: l.editCollection, onTap: run(() => _rename(album.collection))),
                    PmMenuItem(
                      icon: Symbols.photo_library,
                      label: l.changeCover,
                      onTap: run(() async => await changeCover(context, ref, album) ? l.collectionCoverUpdated : null),
                    ),
                    PmMenuItem(icon: Symbols.edit, label: l.rename, onTap: run(() => _rename(album.collection))),
                    const PmMenuDivider(),
                    PmMenuItem(
                      icon: Symbols.delete,
                      label: l.deleteCollection,
                      danger: true,
                      onTap: run(() => _delete(album.collection)),
                    ),
                  ];
                },
              ),
          ]),
          if (ready)
            Expanded(
              child: CustomScrollView(slivers: [
                SliverToBoxAdapter(
                  child: _Summary(
                    title: album?.collection.name ?? l.unsorted,
                    description: album?.collection.description ?? '',
                    count: stamps.length,
                    cover: album != null
                        ? albumFront(album)
                        : stamps.isEmpty
                            ? Icon(Symbols.folder_open, size: 20, color: c.onSurfaceVariant)
                            : StampView.photoOnly(design: stamps.first.design),
                    onRename: album == null ? null : () => toastResult(context, () => _rename(album.collection)),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsetsDirectional.fromSTEB(20, 14, 20, 12),
                  sliver: SliverToBoxAdapter(
                    child: Row(spacing: 8, children: [
                      Expanded(
                        child: Text(
                          l.stampsHeading.toUpperCase(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: PmText.labelMd.copyWith(color: c.onSurfaceVariant),
                        ),
                      ),
                      PmSortButton<StampSort>(
                        small: true,
                        hint: l.sortStamps,
                        options: [
                          (StampSort.newest, l.sortNewest, l.sortNewest),
                          (StampSort.oldest, l.sortOldest, l.sortOldest),
                          (StampSort.name, l.sortName, l.sortName),
                        ],
                        value: _sort,
                        onChanged: (sort) => setState(() => _sort = sort),
                      ),
                      PmViewSwitch(small: true, list: _list, onChanged: (list) => setState(() => _list = list)),
                    ]),
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsetsDirectional.fromSTEB(20, 0, 20, navBar + 72),
                  sliver: stamps.isEmpty
                      ? SliverToBoxAdapter(child: _Empty(onCreate: _add))
                      : TileSliver(
                          count: stamps.length,
                          list: _list,
                          pictureAspect: 322 / 208,
                          tile: (_, i) => _StampTile(
                            stamps[i],
                            onOpen: () => open(stamps[i]),
                            onOptions: () => _options(stamps[i]),
                          ),
                          row: (_, i) => TileRow(
                            thumbnail: _Print(
                              width: 48,
                              height: 56,
                              child: StampView.photoOnly(design: stamps[i].design),
                            ),
                            text: _text(context, stamps[i]),
                            optionsLabel: l.stampOptions(stamps[i].name),
                            onOpen: () => open(stamps[i]),
                            onOptions: () => _options(stamps[i]),
                          ),
                        ),
                ),
              ]),
            ),
        ]),
        if (ready) PositionedDirectional(end: 20, bottom: navBar + 12, child: _AddButton(onTap: _add)),
      ]),
    );
  }
}

TileText _text(BuildContext context, Stamp stamp) => TileText(
      title: stamp.name,
      subtitle: DateFormat('dd MMM yyyy', Localizations.localeOf(context).toString()).format(stamp.date),
    );

/// The mockup's plain white print with a thin edge.
class _Print extends StatelessWidget {
  const _Print({required this.width, required this.height, required this.child, this.degrees = 0});

  final double width, height, degrees;
  final Widget child;

  static final _shadows = [cssShadow(8, 18, .14, spread: -6), cssShadow(2, 5, .06, spread: -1)];

  @override
  Widget build(BuildContext context) =>
      MiniPrint(width: width, height: height, degrees: degrees, padding: 6, shadows: _shadows, child: child);
}

class _Summary extends StatelessWidget {
  const _Summary({
    required this.title,
    required this.description,
    required this.count,
    required this.cover,
    required this.onRename,
  });

  final String title, description;
  final int count;
  final Widget cover;
  final VoidCallback? onRename;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        color: c.surfaceLow,
        border: Border(bottom: BorderSide(color: c.outlineVariant.withValues(alpha: .6))),
      ),
      child: Row(spacing: 12, children: [
        _Print(width: 56, height: 64, degrees: -2, child: cover),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(spacing: 6, children: [
              Flexible(
                child: Semantics(
                  header: true,
                  child: Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: PmText.headlineLg.copyWith(color: c.onSurface),
                  ),
                ),
              ),
              if (onRename case final rename?)
                PmIconButton(
                  icon: Symbols.edit,
                  label: l.renameCollectionTitle,
                  size: 24,
                  iconSize: 14,
                  color: c.onSurfaceVariant,
                  onTap: rename,
                ),
            ]),
            if (description.isNotEmpty)
              Text(
                description,
                key: const Key('album-description'),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: PmText.bodyMd.copyWith(color: c.onSurfaceVariant),
              ),
            Text(l.stampCount(count), style: PmText.labelSm.copyWith(color: c.onSurfaceVariant)),
          ]),
        ),
      ]),
    );
  }
}

class _StampTile extends StatelessWidget {
  const _StampTile(this.stamp, {required this.onOpen, required this.onOptions});

  final Stamp stamp;
  final VoidCallback onOpen, onOptions;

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
                  design: stamp.design,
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
          Padding(padding: const EdgeInsets.symmetric(horizontal: 2), child: _text(context, stamp)),
        ]),
      ),
      PositionedDirectional(
        top: 11,
        end: 11,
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

class _Empty extends StatelessWidget {
  const _Empty({required this.onCreate});

  final VoidCallback onCreate;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    Widget space(double side, Color color, Widget child) => Transform.translate(
          offset: Offset(16 * side, 0),
          child: Transform.rotate(
            angle: 6 * side * pi / 180,
            child: DashedBorder(
              color: color,
              width: 2,
              child: Container(width: 64, height: 80, color: c.surface, alignment: Alignment.center, child: child),
            ),
          ),
        );
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
      decoration: BoxDecoration(
        color: c.surfaceLow,
        border: Border.all(color: c.outlineVariant),
        borderRadius: BorderRadius.circular(PmRadius.md),
      ),
      child: Column(spacing: 14, children: [
        SizedBox(
          height: 96,
          child: LeftToRight(child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            space(
              -1,
              c.outlineVariant,
              Container(
                width: 32,
                height: 40,
                decoration: BoxDecoration(border: Border.all(color: c.outlineVariant.withValues(alpha: .6))),
              ),
            ),
            space(1, c.accentPeach, Icon(Symbols.add, size: 20, color: c.accent)),
          ])),
        ),
        Text(
          l.nothingCollected,
          textAlign: TextAlign.center,
          style: PmText.headlineMd.copyWith(color: c.onSurface),
        ),
        PmPressable(
          onTap: onCreate,
          scale: .95,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(color: c.primary, borderRadius: BorderRadius.circular(PmRadius.full)),
            child: Text(l.createStamp, style: PmText.labelSm.copyWith(color: c.onPrimary)),
          ),
        ),
      ]),
    );
  }
}

class _AddButton extends StatelessWidget {
  const _AddButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    return PmPressable(
      onTap: onTap,
      scale: .95,
      child: Container(
        height: 44,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: c.primary,
          borderRadius: BorderRadius.circular(PmRadius.full),
          boxShadow: PmShadows.lg,
        ),
        child: Row(spacing: 6, children: [
          Icon(Symbols.add, size: 18, color: c.onPrimary),
          Text(context.l10n.addStamp, style: PmText.labelSm.copyWith(color: c.onPrimary)),
        ]),
      ),
    );
  }
}
