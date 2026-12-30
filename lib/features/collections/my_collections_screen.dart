import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/theme/pm_colors.dart';
import '../../core/theme/pm_shadows.dart';
import '../../core/theme/pm_text.dart';
import '../../core/theme/pm_theme.dart';
import '../../core/widgets/dashed_border.dart';
import '../../core/widgets/pm_buttons.dart';
import '../../core/widgets/pm_controls.dart';
import '../../core/widgets/pm_headers.dart';
import '../../core/widgets/pm_overlays.dart';
import '../../core/widgets/pm_pressable.dart';
import '../../data/models.dart';
import '../../data/photo_library.dart';
import '../../data/repositories.dart';
import '../../l10n/l10n.dart';
import '../../stamp/stamp_view.dart';
import 'album_cover.dart';
import 'album_form_sheet.dart';
import 'change_cover_sheet.dart';
import 'time_ago.dart';

enum _Action { rename, cover, favourite, delete }

/// Every album, with search, sorting and the stamps that have no album yet.
class MyCollectionsScreen extends ConsumerStatefulWidget {
  const MyCollectionsScreen({super.key});

  @override
  ConsumerState<MyCollectionsScreen> createState() => _MyCollectionsScreenState();
}

class _MyCollectionsScreenState extends ConsumerState<MyCollectionsScreen> {
  final _search = TextEditingController();
  CollectionSort _sort = CollectionSort.recent;
  bool _list = false;

  /// Shown until the first result of a new search or sorting arrives.
  List<CollectionSummary> _last = const [];

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<void> _create() async {
    final name = await showAlbumFormSheet(context);
    if (name != null && mounted) showPmToast(context, context.l10n.createdNamed(name));
  }

  Future<void> _options(CollectionSummary album) async {
    final l = context.l10n;
    final c = album.collection;
    final action = await showPmSheet<_Action>(
      context,
      title: c.name,
      builder: (context) {
        void choose(_Action action) => Navigator.pop(context, action);
        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 4, children: [
          PmSheetRow(icon: Symbols.edit, label: l.rename, onTap: () => choose(_Action.rename)),
          PmSheetRow(icon: Symbols.photo_library, label: l.changeCover, onTap: () => choose(_Action.cover)),
          PmSheetRow(
            icon: Symbols.favorite,
            iconColor: context.pm.primary,
            label: c.favourite ? l.removeFavourite : l.favourite,
            onTap: () => choose(_Action.favourite),
          ),
          Container(
            height: 1,
            margin: const EdgeInsets.symmetric(vertical: 4),
            color: context.pm.outlineVariant,
          ),
          PmSheetRow(
            icon: Symbols.delete,
            color: context.pm.error,
            label: l.deleteAlbum,
            onTap: () => choose(_Action.delete),
          ),
        ]);
      },
    );
    if (action == null || !mounted) return;
    final albums = ref.read(collectionRepositoryProvider);
    try {
      final done = switch (action) {
        _Action.rename => await _rename(c),
        _Action.cover => await _changeCover(album),
        _Action.favourite => await () async {
            await albums.update(c.copyWith(favourite: !c.favourite));
            return c.favourite ? l.removedFromFavourites : l.addedToFavourites(c.name);
          }(),
        _Action.delete => await () async {
            await albums.delete(c.id);
            return l.albumDeleted(album.stampCount);
          }(),
      };
      if (done != null && mounted) showPmToast(context, done);
    } catch (_) {
      if (mounted) showPmToast(context, l.albumNotSaved);
    }
  }

  Future<String?> _rename(Collection album) async {
    final name = await showAlbumFormSheet(context, album: album);
    return name == null || !mounted ? null : context.l10n.renamedTo(name);
  }

  Future<String?> _changeCover(CollectionSummary album) async {
    final change = await showChangeCoverSheet(context);
    if (change == null) return null;
    var next = album.collection;
    if (change == CoverChange.builtIn) {
      next = nextBuiltInCover(album);
    } else {
      final photo = await ref.read(photoLibraryProvider).pickWithSystemPicker();
      if (photo == null) return null;
      next = next.copyWith(coverPhoto: () => photo.id);
    }
    await ref.read(collectionRepositoryProvider).update(next);
    return mounted ? context.l10n.updatedCover(next.name) : null;
  }

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    final query = _search.text.trim();
    final all = ref.watch(recentAlbumsProvider).value;
    final found = ref.watch(albumsProvider((sort: _sort, text: query))).value;
    final albums = _last = found ?? _last;
    final unsorted = ref.watch(unsortedProvider).value ?? const [];

    void open(CollectionSummary album) => context.push('/collections/${album.collection.id}');

    return Scaffold(
      backgroundColor: c.surface,
      body: Column(children: [
        PmBrandHeader(
          trailing: PmPressable(
            onTap: _create,
            scale: .95,
            label: l.createNewCollection,
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: c.accentBlush,
                border: Border.all(color: c.accentPeach.withValues(alpha: .6)),
                shape: BoxShape.circle,
              ),
              child: Icon(Symbols.add, size: 20, color: c.primary),
            ),
          ),
        ),
        Expanded(
          child: CustomScrollView(slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 14),
              sliver: SliverToBoxAdapter(
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: 14, children: [
                  Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 8,
                    children: [
                      Semantics(
                        header: true,
                        child: Text(l.myCollections, style: PmText.displayLgMobile.copyWith(color: c.onSurface)),
                      ),
                      if (all != null)
                        Text(
                          l.albumsAndStamps(
                            l.albumCount(all.length),
                            l.stampCount(all.fold(0, (sum, a) => sum + a.stampCount)),
                          ),
                          style: PmText.labelSm.copyWith(color: c.onSurfaceVariant),
                        ),
                    ],
                  ),
                  Row(spacing: 8, children: [
                    Expanded(
                      child: PmTextField(
                        controller: _search,
                        label: l.searchCollections,
                        hint: l.searchCollections,
                        icon: Symbols.search,
                        iconSize: 18,
                        iconLeft: 10,
                        height: 40,
                        fill: c.surfaceLow,
                        style: PmText.bodyMd.copyWith(fontSize: 14, height: 20 / 14),
                        padding: EdgeInsets.fromLTRB(33, 10, query.isEmpty ? 10 : 36, 10),
                        textInputAction: TextInputAction.search,
                        onChanged: (_) => setState(() {}),
                        trailing: _search.text.isEmpty
                            ? null
                            : PmIconButton(
                                icon: Symbols.close,
                                label: l.clearSearch,
                                size: 24,
                                iconSize: 16,
                                color: c.onSurfaceVariant,
                                onTap: () => setState(_search.clear),
                              ),
                      ),
                    ),
                    _ViewSwitch(list: _list, onChanged: (list) => setState(() => _list = list)),
                    _SortButton(value: _sort, onChanged: (sort) => setState(() => _sort = sort)),
                  ]),
                ]),
              ),
            ),
            if (found != null && albums.isEmpty)
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
                sliver: SliverToBoxAdapter(child: _NoAlbums(query: query, onCreate: _create)),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                sliver: _list
                    ? SliverList.separated(
                        itemCount: albums.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 10),
                        itemBuilder: (_, i) => _AlbumRow(
                          albums[i],
                          onOpen: () => open(albums[i]),
                          onOptions: () => _options(albums[i]),
                        ),
                      )
                    : SliverLayoutBuilder(builder: (context, constraints) {
                        final text = MediaQuery.textScalerOf(context);
                        final width = (constraints.crossAxisExtent - 12) / 2;
                        final lines = [PmText.titleMd, PmText.labelSm]
                            .fold(0.0, (sum, s) => sum + (text.scale(s.fontSize!) * s.height!).ceilToDouble());
                        return SliverGrid.builder(
                          itemCount: albums.length,
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            mainAxisExtent: width * 5 / 4 + 6 + lines,
                          ),
                          itemBuilder: (_, i) => _AlbumCard(
                            albums[i],
                            onOpen: () => open(albums[i]),
                            onOptions: () => _options(albums[i]),
                          ),
                        );
                      }),
              ),
            SliverPadding(
              padding: EdgeInsets.fromLTRB(20, 16, 20, MediaQuery.paddingOf(context).bottom + 24),
              sliver: SliverToBoxAdapter(
                child: unsorted.isEmpty
                    ? null
                    : _Unsorted(unsorted, onOrganize: () => context.push('/collections/unsorted')),
              ),
            ),
          ]),
        ),
      ]),
    );
  }
}

class _ViewSwitch extends StatelessWidget {
  const _ViewSwitch({required this.list, required this.onChanged});

  final bool list;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    return Container(
      height: 40,
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: c.surfaceLow,
        border: Border.all(color: c.outlineVariant),
        borderRadius: BorderRadius.circular(PmRadius.md),
      ),
      child: Row(children: [
        for (final (value, icon, label) in [
          (false, Symbols.grid_view, l.gridView),
          (true, Symbols.view_list, l.listView),
        ])
          PmPressable(
            onTap: () => onChanged(value),
            scale: 1,
            label: label,
            selected: value == list,
            expandTarget: false,
            child: Container(
              width: 32,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: value == list ? c.surface : null,
                borderRadius: BorderRadius.circular(PmRadius.sm),
                boxShadow: value == list ? PmShadows.sm : const [],
              ),
              child: Icon(icon, size: 18, color: value == list ? c.onSurface : c.onSurfaceVariant),
            ),
          ),
      ]),
    );
  }
}

class _SortButton extends StatelessWidget {
  const _SortButton({required this.value, required this.onChanged});

  final CollectionSort value;
  final ValueChanged<CollectionSort> onChanged;

  static const _menuWidth = 176.0;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    final small = PmText.labelSm.copyWith(color: c.onSurface);
    return MenuAnchor(
      clipBehavior: Clip.none,
      alignmentOffset: const Offset(-_menuWidth, 4),
      style: const MenuStyle(
        alignment: AlignmentDirectional.bottomEnd,
        backgroundColor: WidgetStatePropertyAll(Colors.transparent),
        elevation: WidgetStatePropertyAll(0),
        padding: WidgetStatePropertyAll(EdgeInsets.zero),
      ),
      menuChildren: [
        Builder(
          builder: (context) => Container(
            width: _menuWidth,
            padding: const EdgeInsets.symmetric(vertical: 4),
            decoration: BoxDecoration(
              color: c.surface,
              border: Border.all(color: c.outlineVariant),
              borderRadius: BorderRadius.circular(PmRadius.md),
              boxShadow: PmShadows.lg,
            ),
            child: Column(children: [
              for (final (sort, label) in [
                (CollectionSort.recent, l.sortRecentLong),
                (CollectionSort.newest, l.sortNewest),
                (CollectionSort.alphabetical, l.sortAlphabetical),
              ])
                PmPressable(
                  onTap: () {
                    MenuController.maybeOf(context)?.close();
                    onChanged(sort);
                  },
                  scale: 1,
                  selected: sort == value,
                  expandTarget: false,
                  child: Container(
                    color: sort == value ? c.accentBlush.withValues(alpha: .5) : null,
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    constraints: const BoxConstraints(minHeight: 32),
                    child: Row(children: [
                      Expanded(
                        child: Text(label, style: sort == value ? small.copyWith(color: c.primary) : small),
                      ),
                      if (sort == value) Icon(Symbols.check, size: 16, color: c.primary),
                    ]),
                  ),
                ),
            ]),
          ),
        ),
      ],
      builder: (_, menu, _) => PmPressable(
        onTap: () => menu.isOpen ? menu.close() : menu.open(),
        scale: .95,
        child: Semantics(
          hint: l.sortCollections,
          child: Container(
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              color: c.surfaceLow,
              border: Border.all(color: c.outlineVariant),
              borderRadius: BorderRadius.circular(PmRadius.md),
            ),
            child: Row(mainAxisSize: MainAxisSize.min, spacing: 4, children: [
              Icon(Symbols.sort, size: 18, color: c.onSurfaceVariant),
              Text(
                switch (value) {
                  CollectionSort.recent => l.sortRecent,
                  CollectionSort.newest => l.sortNewest,
                  CollectionSort.alphabetical => l.sortAlphabeticalShort,
                },
                style: small,
              ),
            ]),
          ),
        ),
      ),
    );
  }
}

String _about(BuildContext context, CollectionSummary album) => context.l10n.albumsAndStamps(
      context.l10n.stampCount(album.stampCount),
      timeAgo(context.l10n, album.collection.updatedAt),
    );

class _AlbumCard extends StatelessWidget {
  const _AlbumCard(this.album, {required this.onOpen, required this.onOptions});

  final CollectionSummary album;
  final VoidCallback onOpen, onOptions;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    final collection = album.collection;
    BoxDecoration round(double edge) => BoxDecoration(
          color: c.surface.withValues(alpha: .9),
          border: Border.all(color: c.outlineVariant.withValues(alpha: edge)),
          shape: BoxShape.circle,
        );
    return Stack(children: [
      PmPressable(
        onTap: onOpen,
        scale: .98,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, spacing: 6, children: [
          Expanded(
            child: Container(
              width: double.infinity,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: albumTint(c, collection.tint),
                borderRadius: BorderRadius.circular(PmRadius.md),
              ),
              foregroundDecoration: BoxDecoration(
                border: Border.all(color: c.outlineVariant),
                borderRadius: BorderRadius.circular(PmRadius.md),
              ),
              padding: const EdgeInsets.all(11),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                SizedBox(
                  height: 28,
                  child: collection.favourite
                      ? Center(
                          widthFactor: 1,
                          child: Container(
                            width: 24,
                            height: 24,
                            decoration: round(.7),
                            child: Icon(
                              Symbols.favorite,
                              size: 14,
                              fill: 1,
                              color: c.primary,
                              semanticLabel: l.favourited,
                            ),
                          ),
                        )
                      : null,
                ),
                Expanded(
                  child: Center(
                    child: Stack(alignment: Alignment.center, clipBehavior: Clip.none, children: [
                      MiniPrint(
                        width: 80,
                        height: 96,
                        offset: const Offset(-16, 4),
                        degrees: -6,
                        child: albumBack(album),
                      ),
                      MiniPrint(
                        width: 80,
                        height: 96,
                        offset: const Offset(12, -4),
                        degrees: 3,
                        child: albumFront(album),
                      ),
                    ]),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: c.surface.withValues(alpha: .85),
                    border: Border.all(color: c.outlineVariant.withValues(alpha: .7)),
                    borderRadius: BorderRadius.circular(PmRadius.sm),
                  ),
                  child: Text(
                    album.tag,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: PmText.labelSm.copyWith(color: c.onSurfaceVariant),
                  ),
                ),
              ]),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(
                collection.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: PmText.titleMd.copyWith(color: c.onSurface),
              ),
              Text(
                _about(context, album),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: PmText.labelSm.copyWith(color: c.onSurfaceVariant),
              ),
            ]),
          ),
        ]),
      ),
      Positioned(
        top: 11,
        right: 11,
        child: PmPressable(
          onTap: onOptions,
          scale: .95,
          label: l.collectionOptions(collection.name),
          child: Container(
            width: 28,
            height: 28,
            decoration: round(.8),
            child: Icon(Symbols.more_vert, size: 16, color: c.onSurface),
          ),
        ),
      ),
    ]);
  }
}

class _AlbumRow extends StatelessWidget {
  const _AlbumRow(this.album, {required this.onOpen, required this.onOptions});

  final CollectionSummary album;
  final VoidCallback onOpen, onOptions;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    final collection = album.collection;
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
              padding: const EdgeInsets.fromLTRB(10, 10, 0, 10),
              child: Row(spacing: 12, children: [
                Container(
                  width: 56,
                  height: 64,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: albumTint(c, collection.tint),
                    borderRadius: BorderRadius.circular(PmRadius.sm),
                  ),
                  foregroundDecoration: BoxDecoration(
                    border: Border.all(color: c.outlineVariant),
                    borderRadius: BorderRadius.circular(PmRadius.sm),
                  ),
                  child: Stack(alignment: Alignment.center, children: [
                    MiniPrint(
                      width: 36,
                      height: 44,
                      offset: const Offset(-6, 0),
                      degrees: -6,
                      child: albumBack(album),
                    ),
                    MiniPrint(
                      width: 36,
                      height: 44,
                      offset: const Offset(6, 0),
                      degrees: 3,
                      child: albumFront(album),
                    ),
                  ]),
                ),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(spacing: 6, children: [
                      Flexible(
                        child: Text(
                          collection.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: PmText.titleMd.copyWith(color: c.onSurface),
                        ),
                      ),
                      if (collection.favourite)
                        Icon(Symbols.favorite, size: 14, fill: 1, color: c.primary, semanticLabel: l.favourited),
                    ]),
                    Text(_about(context, album), style: PmText.labelSm.copyWith(color: c.onSurfaceVariant)),
                  ]),
                ),
              ]),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: PmIconButton(
            icon: Symbols.more_vert,
            label: l.collectionOptions(collection.name),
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

class _NoAlbums extends StatelessWidget {
  const _NoAlbums({required this.query, required this.onCreate});

  final String query;
  final VoidCallback onCreate;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
      decoration: BoxDecoration(
        color: c.surfaceLow,
        border: Border.all(color: c.outlineVariant),
        borderRadius: BorderRadius.circular(PmRadius.md),
      ),
      child: Column(spacing: 12, children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: c.accentBlush,
            border: Border.all(color: c.accentPeach.withValues(alpha: .5)),
            shape: BoxShape.circle,
          ),
          child: Icon(Symbols.photo_album, size: 24, color: c.primary),
        ),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 240),
          child: Column(spacing: 4, children: [
            Text(
              l.noAlbumsTitle,
              textAlign: TextAlign.center,
              style: PmText.headlineMd.copyWith(color: c.onSurface),
            ),
            Text(
              query.isEmpty ? l.noAlbumsBody : l.noAlbumsMatch(query),
              textAlign: TextAlign.center,
              style: PmText.bodyMd.copyWith(color: c.onSurfaceVariant),
            ),
          ]),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 4),
          child: PmPressable(
            onTap: onCreate,
            scale: .95,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(color: c.primary, borderRadius: BorderRadius.circular(PmRadius.full)),
              child: Text(l.createCollectionButton, style: PmText.labelSm.copyWith(color: c.onPrimary)),
            ),
          ),
        ),
      ]),
    );
  }
}

class _Unsorted extends StatelessWidget {
  const _Unsorted(this.stamps, {required this.onOrganize});

  final List<Stamp> stamps;
  final VoidCallback onOrganize;

  @override
  Widget build(BuildContext context) {
    final c = context.pm;
    final l = context.l10n;
    return DashedBorder(
      color: c.outlineVariant,
      radius: PmRadius.md,
      child: Container(
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(color: c.surfaceLow, borderRadius: BorderRadius.circular(PmRadius.md)),
        child: Row(spacing: 12, children: [
          SizedBox(
            width: 48,
            height: 44,
            child: Stack(clipBehavior: Clip.none, children: [
              for (var i = min(stamps.length, 2) - 1; i >= 0; i--)
                Positioned(
                  left: i == 0 ? 14 : 0,
                  top: i == 0 ? 0 : 4,
                  child: MiniPrint(
                    width: 32,
                    height: 36,
                    degrees: i == 0 ? 6 : -6,
                    child: StampView.photoOnly(design: stamps[i].design),
                  ),
                ),
            ]),
          ),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(spacing: 6, children: [
                Flexible(
                  child: Text(
                    l.unsorted,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: PmText.titleMd.copyWith(color: c.onSurface),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: c.surfaceHigh,
                    borderRadius: BorderRadius.circular(PmRadius.full),
                  ),
                  child: Text('${stamps.length}', style: PmText.labelSm.copyWith(color: c.onSurface)),
                ),
              ]),
              Text(
                l.unsortedBody,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: PmText.labelSm.copyWith(color: c.onSurfaceVariant),
              ),
            ]),
          ),
          PmPressable(
            onTap: onOrganize,
            scale: .95,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: c.surface,
                border: Border.all(color: c.outlineVariant),
                borderRadius: BorderRadius.circular(PmRadius.full),
              ),
              child: Text(l.organize, style: PmText.labelSm.copyWith(color: c.onSurface)),
            ),
          ),
        ]),
      ),
    );
  }
}
